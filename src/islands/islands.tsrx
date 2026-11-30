import { createPortal, useEffect, useRef, useState } from 'octane'
import { Button } from '../components/ui/Button.tsrx'
import { SlidersHorizontal, X } from '../components/ui/icons.tsrx'
import { BackToBooksLink } from '../features/book/components/BackToBooksLink.tsrx'
import { BookSearch } from '../features/book/components/BookSearch.tsrx'
import { BookSidebar } from '../features/book/components/BookSidebar.tsrx'
import { CatalogParamsContext, paramsFromRouteUrl } from '../lib/catalog-context'

// The islands of the `hydrate: 'islands'` routes. Each one is an independent
// root, so it does not see the shell's context: it gets the page URL as a
// (serialized) prop and provides the catalog params from it again. (The
// compiler rejects captures computed in the shell, e.g. already-parsed params.)

type Props = { url: string }

export function DesktopSidebarIsland(props: Props) @{
  <CatalogParamsContext value={paramsFromRouteUrl(props.url)}>
    <BookSidebar idPrefix="desktop" />
  </CatalogParamsContext>
}

export function SearchIsland(props: Props) @{
  <CatalogParamsContext value={paramsFromRouteUrl(props.url)}>
    <BookSearch />
  </CatalogParamsContext>
}

export function BackLinkIsland(props: Props & { class?: string }) @{
  <CatalogParamsContext value={paramsFromRouteUrl(props.url)}>
    <BackToBooksLink class={props.class} />
  </CatalogParamsContext>
}

/**
 * The header's filter button plus the sidebar dialog it opens. The dialog is
 * portaled to <body> (the sticky header's backdrop-filter would trap a `fixed`
 * child), so trigger and dialog live in one island.
 */
export function MobileSidebarIsland(props: Props) @{
  const [open, setOpen] = useState(false)
  const dialogRef = useRef<HTMLDivElement | null>(null)

  useEffect(() => {
    if (!open) return
    const previous = document.activeElement as HTMLElement | null
    dialogRef.current?.focus()
    const onKey = (event: KeyboardEvent) => {
      if (event.key === 'Escape') setOpen(false)
    }
    document.addEventListener('keydown', onKey)
    const overflow = document.body.style.overflow
    document.body.style.overflow = 'hidden'
    return () => {
      document.removeEventListener('keydown', onKey)
      document.body.style.overflow = overflow
      previous?.focus()
    }
  }, [open])

  <>
    <Button aria-label="Open filters" class="md:hidden" onClick={() => setOpen(true)} size="icon" variant="ghost">
      <SlidersHorizontal class="size-4" />
    </Button>
    @if (open) {
      <>
        {createPortal(
          <CatalogParamsContext value={paramsFromRouteUrl(props.url)}>
            <div class="fixed inset-0 z-40 bg-black/45 backdrop-blur-[2px] md:hidden" onClick={() => setOpen(false)} />
            <div
              aria-label="Book filters"
              aria-modal="true"
              class="border-divider bg-surface dark:border-divider-dark dark:bg-surface-dark fixed inset-y-0 left-0 z-50 flex w-[min(20rem,calc(100vw-3rem))] max-w-full touch-pan-y flex-col overflow-x-hidden border-r pt-[max(1rem,env(safe-area-inset-top))] pr-4 pb-[max(1rem,env(safe-area-inset-bottom))] pl-[max(1rem,env(safe-area-inset-left))] shadow-2xl outline-none md:hidden"
              onClick={(event: MouseEvent) => {
                if ((event.target as HTMLElement).closest('a[href]')) setOpen(false)
              }}
              ref={dialogRef}
              role="dialog"
              tabIndex={-1}
            >
              <h2 class="sr-only">Book filters</h2>
              <button
                aria-label="Close filters"
                class="text-muted hover:bg-card focus-visible:ring-accent dark:hover:bg-card-dark absolute top-[max(0.75rem,env(safe-area-inset-top))] right-3 grid size-9 place-items-center rounded-md hover:text-black focus-visible:ring-2 focus-visible:outline-none dark:hover:text-white"
                onClick={() => setOpen(false)}
                type="button"
              >
                <X class="size-5" />
              </button>
              <BookSidebar idPrefix="mobile" mobile />
            </div>
          </CatalogParamsContext>,
          document.body,
        )}
      </>
    }
  </>
}
