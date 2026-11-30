import { createContext, createPortal, useContext, useEffect, useRef, useState, type OctaneNode } from 'octane'
import { Button } from '@/components/ui/Button.tsrx'
import { SlidersHorizontal, X } from '@/components/ui/icons.tsrx'

// Replaces the Ariakit dialog. The trigger sits in the sticky header, whose
// backdrop-filter would trap a `fixed` child, so the dialog renders here at the
// layout root and the trigger reaches it through context.
const OpenContext = createContext<((open: boolean) => void) | null>(null)

export function MobileBookSidebar(props: { children?: OctaneNode; sidebar: OctaneNode }) @{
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

  <OpenContext value={setOpen}>
    {props.children}
    @if (open) {
      <>
        {createPortal(
          <>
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
              {props.sidebar}
            </div>
          </>,
          document.body,
        )}
      </>
    }
  </OpenContext>
}

export function MobileBookSidebarTrigger() @{
  const setOpen = useContext(OpenContext)
  @if (setOpen) {
    <Button aria-label="Open filters" class="md:hidden" onClick={() => setOpen(true)} size="icon" variant="ghost">
      <SlidersHorizontal class="size-4" />
    </Button>
  }
}
