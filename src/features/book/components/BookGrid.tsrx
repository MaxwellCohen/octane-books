import { EmptyState } from '@/components/ui/EmptyState.tsrx'
import { ITEMS_PER_PAGE, PRIORITY_COVER_COUNT } from '@/features/book/book-constants'
import type { BookSummary } from '@/features/book/book-types'
import type { SearchParams } from '@/lib/url-state'
import { BookCard, BookCardSkeleton } from './BookCard.tsrx'

const gridClass = 'grid grid-cols-3 gap-4 sm:grid-cols-4 md:grid-cols-5 lg:grid-cols-6 xl:grid-cols-7'

export function BookGrid(props: { books: BookSummary[]; searchParams: SearchParams }) @{
  @if (props.books.length === 0) {
    <EmptyState
      body="Nothing matched these filters. Try widening the year range or clearing the search."
      title="No books found"
    />
  } @else {
    <div class={gridClass}>
      @for (const book of props.books; index i; key book.id) {
        <BookCard book={book} priority={i < PRIORITY_COVER_COUNT} searchParams={props.searchParams} />
      }
    </div>
  }
}

const SKELETONS = Array.from({ length: ITEMS_PER_PAGE }, (_, index) => index)

export function BookGridSkeleton() @{
  <div aria-hidden="true" class={gridClass}>
    @for (const index of SKELETONS; key index) {
      <BookCardSkeleton />
    }
  </div>
}
