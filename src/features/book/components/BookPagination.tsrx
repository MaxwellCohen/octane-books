import { ChevronLeft, ChevronRight } from '../../../components/ui/icons.tsrx'
import { Skeleton } from '../../../components/ui/Skeleton.tsrx'
import { buildHref, getCurrentPage, getTotalPages, withPage, type SearchParams } from '../../../lib/url-state'
import { cn } from '../../../lib/utils'

const stepClass =
  'text-muted hover:bg-card dark:hover:bg-card-dark focus-visible:ring-action/40 inline-flex h-8 items-center gap-1.5 rounded-full px-3 text-sm font-medium transition-colors hover:text-black focus-visible:ring-2 focus-visible:outline-none dark:hover:text-white'
const disabledClass = cn(stepClass, 'pointer-events-none opacity-40')

export function BookPagination(props: { searchParams: SearchParams; totalResults: number }) @{
  const totalPages = getTotalPages(props.totalResults)
  const currentPage = getCurrentPage(props.searchParams, totalPages)

  <nav aria-label="Pagination" class="flex items-center justify-between gap-4">
    @if (currentPage > 1) {
      <a aria-label="Previous page" class={stepClass} href={buildHref(withPage(props.searchParams, currentPage - 1))}>
        <ChevronLeft class="size-4" />
        Previous
      </a>
    } @else {
      <span aria-disabled="true" class={disabledClass}>
        <ChevronLeft class="size-4" />
        Previous
      </span>
    }

    <p class="text-muted flex items-center gap-2 text-xs tabular-nums sm:text-sm">
      <span class="hidden sm:inline">
        <span class="font-medium text-black dark:text-white">{props.totalResults.toLocaleString('en-US')}</span>
        {' books'}
      </span>
      <span aria-hidden="true" class="bg-divider dark:bg-divider-dark hidden h-3 w-px sm:block" />
      <span>{'Page ' + currentPage.toLocaleString('en-US') + ' of ' + totalPages.toLocaleString('en-US')}</span>
    </p>

    @if (currentPage < totalPages) {
      <a aria-label="Next page" class={stepClass} href={buildHref(withPage(props.searchParams, currentPage + 1))}>
        Next
        <ChevronRight class="size-4" />
      </a>
    } @else {
      <span aria-disabled="true" class={disabledClass}>
        Next
        <ChevronRight class="size-4" />
      </span>
    }
  </nav>
}

export function BookPaginationSkeleton() @{
  <div aria-hidden="true" class="flex items-center justify-between gap-4">
    <span class={disabledClass}>
      <ChevronLeft class="size-4" />
      Previous
    </span>
    <div class="flex items-center gap-2">
      <Skeleton class="skeleton-subtle hidden h-4 w-20 sm:block" />
      <span class="bg-divider dark:bg-divider-dark hidden h-3 w-px sm:block" />
      <Skeleton class="skeleton-subtle h-4 w-20" />
    </div>
    <span class={disabledClass}>
      Next
      <ChevronRight class="size-4" />
    </span>
  </div>
}
