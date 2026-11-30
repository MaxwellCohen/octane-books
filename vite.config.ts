import { fileURLToPath } from 'node:url'
import tailwindcss from '@tailwindcss/vite'
import { octane } from '@octanejs/vite-plugin'
import { defineConfig } from 'vite'
import { buildHost } from './adapters/host.ts'

export default defineConfig({
  // octane.config.ts is bundled into the server and evaluated at runtime, where
  // the host's build flags are gone; bake the build-time choice in.
  define: { __OCTANE_HOST__: JSON.stringify(buildHost()) },
  resolve: {
    alias: { '@': fileURLToPath(new URL('./src', import.meta.url)) },
  },
  plugins: [tailwindcss(), octane()],
})
