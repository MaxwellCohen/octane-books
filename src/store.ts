import type { Context } from '@octanejs/vite-plugin'
import { createDataStore, serverTransport } from 'octane/data'
import { data } from './data.tsrx'

/**
 * Opens the store every route renders inside (`data` in octane.config.ts).
 *
 * On the server there is one store per request; its `data` calls run in
 * process and what it loads is seeded into the page. In the browser the store
 * starts from that seed, so hydration makes no requests. Navigation is a full
 * page load, so a plain in-page store is enough (no shared data worker).
 */
export default function open(seed: string | null, context: Context | null) {
  return createDataStore(context ? { transport: serverTransport(data) } : { transport: serverTransport(data), seed })
}
