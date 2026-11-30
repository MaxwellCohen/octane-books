import { cloudflare } from '@octanejs/adapter-cloudflare'
import { vercel } from '@octanejs/adapter-vercel'
import { defineConfig, RenderRoute } from '@octanejs/vite-plugin'
import { buildHost, type Host } from './adapters/host'
import { netlify } from './adapters/netlify'
import { bookStatus } from './src/server/book-status'

declare const __OCTANE_HOST__: Host | undefined

// The build picks the host adapter from an env flag; with none it targets Node
// (`node dist/server/entry.js`). This file is also bundled into the server and
// evaluated there, so it reads the build-time value vite.config.ts defines.
const host = typeof __OCTANE_HOST__ === 'string' ? __OCTANE_HOST__ : buildHost()
const adapter =
  host === 'cloudflare'
    ? cloudflare()
    : host === 'vercel'
      ? // The adapter defaults to the build machine's Node major; Vercel only runs 22/24.
        vercel({ serverless: { runtime: 'nodejs24.x' } })
      : host === 'netlify'
        ? netlify()
        : undefined

export default defineConfig({
  adapter,
  data: '/src/store.ts',
  router: {
    routes: [
      new RenderRoute({ path: '/', entry: ['Home', '/src/routes/Home.tsrx'], layout: '/src/Layout.tsrx' }),
      new RenderRoute({
        path: '/:id',
        entry: ['Book', '/src/routes/Book.tsrx'],
        layout: '/src/Layout.tsrx',
        before: [bookStatus],
      }),
      new RenderRoute({
        path: '/*path',
        entry: ['NotFound', '/src/routes/NotFound.tsrx'],
        layout: '/src/Layout.tsrx',
        status: 404,
      }),
    ],
  },
})
