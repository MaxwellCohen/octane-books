# Optimizations (`optimized` branch)

`main` uses Octane's defaults: full hydration, streaming SSR with `@pending` fallbacks, Octane Data reads and Google Fonts. This branch changes the following. Each item says whether Octane provides it or it is hand-written.

| Change | Kind | Where |
| --- | --- | --- |
| **Island hydration.** Every route is `hydrate: 'islands'`. The page is a static shell, and only the `<Hydrate independent>` islands load JavaScript: the desktop sidebar (`visible()`), the search box (`interaction()`, prefetched on `idle()`), the mobile filter button and dialog (`interaction()`), and the back link (`idle()`). Measured on the home page with the Node build (uncompressed JS): phone width loads 79 KB, against 481 KB on `main`; desktop loads 436 KB, against 483 KB, because the sidebar island is visible at once and pulls in the filter code. | Framework feature (`RenderRoute({ hydrate: 'islands' })`, `<Hydrate independent>`, `octane/hydration` strategies) | `octane.config.ts`, `src/Layout.tsrx`, `src/routes/*.tsrx`, `src/islands/islands.tsrx` |
| **Data loaded before render.** A shell never runs in the browser, so it has nothing to suspend on. Route `before` middlewares load the page's data and pass it to the shell in request `state`. They also set the 404 for unknown ids and the 500 for errors. This replaces `main`'s Octane Data store, so data-store caching is not used. The catalog cache below replaces it. | Framework feature (route `before` middleware + `state`), hand-written loaders | `src/server/pages.ts`, `src/lib/page-state.ts` |
| **Server catalog cache.** Query results are kept in memory with in-flight deduplication, plus each host's shared cache: the Cache API (`caches.default`) on Cloudflare, `getCache` on Vercel, and Blobs on Netlify. There are no KV writes. The cache is ported from `react-router-books/optimized`. | Hand-written | `src/lib/server/catalog-cache.ts`, `src/features/book/book-queries.server.ts` |
| **Document `Cache-Control`.** A 200 page gets `public, max-age=0, s-maxage=300, stale-while-revalidate=3600`. Any other status gets `no-store`. | Framework feature (global `middlewares`), hand-written policy | `src/server/pages.ts` (`cacheHeaders`) |
| **Immutable assets.** Hashed `/assets/*` files are cached for a year. The Vercel adapter adds this itself. Cloudflare uses `public/_headers`, and Netlify uses `netlify.toml`. | Framework feature on Vercel, hand-written elsewhere | `public/_headers`, `netlify.toml` |
| **Self-hosted Geist.** The fonts come from `@fontsource-variable/geist` and `geist-mono`, bundled by Vite, so Google Fonts is no longer requested. | Hand-written | `src/styles/global.css`, `index.html` |
| **Font preload.** The Latin Geist woff2 file is preloaded from the shell with `preload()`. | Framework feature (`preload` from `octane`) | `src/Layout.tsrx` |

## Trade-offs

- **No live loading states.** The server waits for data before it sends the page, so the `@pending` skeletons don't show and `?delay=` holds the whole response.
- **Covers have no error fallback.** A broken cover shows its thumbhash placeholder instead of a "Cover unavailable" message, because an `onError` handler would need client code in the shell.
- **Island wrappers need layout CSS.** Each island renders inside a wrapper `<div>`, so `global.css` gives the wrappers flex or `display: contents` rules. Without them the sidebar and header layouts break.
