import { useSyncExternalStore } from 'octane'
import { buildHref, type SearchParams } from './url-state'
import { cleanSearch } from './search-schema'

// Navigation is a plain document load (Octane has no client router), so
// "pending" is true from the moment we start one until the next page replaces this one.
let pending = false
const listeners = new Set<() => void>()

function setPending(value: boolean) {
  if (pending === value) return
  pending = value
  for (const listener of listeners) listener()
}

if (typeof window !== 'undefined') {
  // A page restored from the back/forward cache must not stay "pending".
  window.addEventListener('pageshow', () => setPending(false))
}

function subscribe(listener: () => void) {
  listeners.add(listener)
  return () => listeners.delete(listener)
}

export function useNavigationPending(): boolean {
  return useSyncExternalStore(
    subscribe,
    () => pending,
    () => false,
  )
}

/** Replace the current entry with the catalog for `next` (mirrors RR's `navigate(..., { replace: true })`). */
export function replaceCatalog(next: SearchParams) {
  const href = buildHref(cleanSearch(next))
  setPending(true)
  window.location.replace(href)
}

/** Mark a link click as a pending navigation (for spinners). */
export function markNavigating() {
  setPending(true)
}
