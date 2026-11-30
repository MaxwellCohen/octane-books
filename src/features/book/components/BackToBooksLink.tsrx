import { ArrowLeft } from '../../../components/ui/icons.tsrx'
import { useCatalogParams } from '../../../lib/catalog-context'
import { buildHref } from '../../../lib/url-state'
import { cn } from '../../../lib/utils'

const linkClass =
  'text-muted hover:bg-card dark:hover:bg-card-dark -ml-1.5 inline-flex w-fit items-center gap-2 rounded-full px-3 py-1.5 text-sm font-medium transition-colors hover:text-black dark:hover:text-white'

function cameFromThisSite() {
  if (window.history.length <= 1 || !document.referrer) return false
  try {
    return new URL(document.referrer).origin === window.location.origin
  } catch {
    return false
  }
}

export function BackToBooksLink(props: { class?: string }) @{
  const current = useCatalogParams()
  const href = buildHref(current)

  // A real link (works before hydration); after hydration it goes back in
  // history when we came from the grid, so the grid's scroll position survives.
  <a
    class={cn(linkClass, props.class)}
    href={href}
    onClick={(event: MouseEvent) => {
      if (event.metaKey || event.ctrlKey || event.shiftKey || event.button !== 0) return
      if (!cameFromThisSite()) return
      event.preventDefault()
      window.history.back()
    }}
  >
    <ArrowLeft aria-hidden="true" class="size-4" />
    Back to books
  </a>
}
