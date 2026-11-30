import { BookMark } from '../../../components/ui/BookMark.tsrx'
import { useCatalogParams } from '../../../lib/catalog-context'
import { buildHref } from '../../../lib/url-state'

export function HomeLink() @{
  const current = useCatalogParams()

  <a
    aria-label="Octane Books home"
    class="inline-flex items-center gap-2 text-base font-semibold tracking-tight"
    href={buildHref({ delay: current.delay })}
  >
    <BookMark class="text-action size-5" />
    Octane Books
  </a>
}
