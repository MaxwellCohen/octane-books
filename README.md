# Octane Books (optimized)

This is the `optimized` branch: island hydration, a server catalog cache, CDN cache headers and self-hosted fonts. `OPTIMIZATIONS.md` lists each change. `main` keeps the framework defaults.

Goodreads catalog demo built with [Octane](https://octanejs.dev/): `.tsrx` components compiled to direct DOM code, server rendering, Tailwind CSS v4, and Drizzle on Neon Postgres. Port of the shared "Books" app (markup and behavior follow `react-router-books`).

## Environment

Copy `.env.example` to `.env`.

- `POSTGRES_URL` — Postgres connection string. Leave empty to serve the built-in preview catalog.
- `API_DELAY_MS` — optional artificial server latency in milliseconds.

## Commands

- `pnpm dev` — Vite dev server
- `pnpm build` — production build (`dist/client` + `dist/server`)
- `pnpm start` — serve the build with Node (`PORT` env)
- `pnpm typecheck` — `tsrx-tsc --noEmit`

## How it is put together

- `octane.config.ts` — routes (`/`, `/:id`, a 404 catch-all), the shared `Layout`, and a global middleware that sets document `Cache-Control`. Every route is `hydrate: 'islands'`.
- `src/server/pages.ts` — `before` middlewares that load each page's data (through `src/lib/server/catalog-cache.ts`) and pass it to the route in `state`. Unknown book ids get a real HTTP 404.
- `src/islands/islands.tsrx` — the only components that hydrate: the desktop sidebar, the search box, the mobile filter button and dialog, and the book page's back link.
- Navigation is document navigation: Octane has no client router, so search, filters and pagination change the URL with `location.replace` and the server renders the next page.

## Deployment

| Host | Build flag | Adapter |
| --- | --- | --- |
| Cloudflare Workers (https://octane-books-optimized.to-email-max.workers.dev) | `CLOUDFLARE=1` (or `WORKERS_CI`) | `@octanejs/adapter-cloudflare` |
| Vercel | `VERCEL=1` (set by Vercel) | `@octanejs/adapter-vercel` |
| Netlify | `NETLIFY=1` (set by Netlify) | `adapters/netlify.ts` (hand-written; Octane ships none) |

- The build picks the adapter from the flag; with none it targets Node. `vite.config.ts` bakes the choice in, because the config is bundled into the server.
- Git pushes reach Vercel and Netlify through build hooks (`.github/workflows/*-deploy.yml`); Cloudflare deploys from `.github/workflows/deploy-cloudflare.yml`. Commit markers such as `[skip vercel]` are explained in `.github/scripts/deploy-gate.mjs`.
- `POSTGRES_URL` is set on every host. Without it the app serves the preview catalog.
