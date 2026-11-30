import { useDataStore, useRead } from 'octane/data/octane'
import { Button } from '@/components/ui/Button.tsrx'
import { ErrorState } from '@/components/ui/ErrorState.tsrx'
import { booksCount, booksPage } from '@/features/book/books.data'
import { BookGrid, BookGridSkeleton } from '@/features/book/components/BookGrid.tsrx'
import { BookPagination, BookPaginationSkeleton } from '@/features/book/components/BookPagination.tsrx'
import { paramsFromRouteUrl } from '@/lib/catalog-context'
import type { SearchParams } from '@/lib/url-state'

function HomeBooks(props: { searchParams: SearchParams }) @{
  const books = useRead(useDataStore().read(booksPage, props.searchParams))
  <BookGrid books={books} searchParams={props.searchParams} />
}

function HomePagination(props: { searchParams: SearchParams }) @{
  const total = useRead(useDataStore().read(booksCount, props.searchParams))
  <BookPagination searchParams={props.searchParams} totalResults={total} />
}

export function Home(props: { params: Record<string, string>; url: string }) @{
  const searchParams = paramsFromRouteUrl(props.url)

  <>
    <title>Books · Octane Books</title>
    @try {
      <div class="flex min-h-0 flex-1 flex-col">
        <div class="flex-1 px-4 py-5 transition-opacity duration-200 ease-out group-has-[[data-filtering]]:opacity-60 sm:px-6">
          @try {
            <HomeBooks searchParams={searchParams} />
          } @pending {
            <BookGridSkeleton />
          }
        </div>
        <footer class="border-divider dark:border-divider-dark mt-auto border-t px-4 py-3 sm:px-6">
          @try {
            <HomePagination searchParams={searchParams} />
          } @pending {
            <BookPaginationSkeleton />
          }
        </footer>
      </div>
    } @catch (error) {
      <ErrorState body={error instanceof Error ? error.message : undefined} title="Can't load books">
        <Button class="mt-1" onClick={() => window.location.reload()} size="sm" variant="secondary">
          Try again
        </Button>
      </ErrorState>
    }
  </>
}
