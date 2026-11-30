import type { RenderRouteProps } from '@octanejs/vite-plugin'
import { buttonClasses } from '../components/ui/button'
import { ErrorState } from '../components/ui/ErrorState.tsrx'
import { BookGrid } from '../features/book/components/BookGrid.tsrx'
import { BookPagination } from '../features/book/components/BookPagination.tsrx'
import { readHome, readError } from '../lib/page-state'

// Static shell: the `loadHome` middleware already fetched this page's data.
export function Home(props: RenderRouteProps) @{
  const data = readHome(props.state)
  const error = readError(props.state)

  <>
    <title>Books · Octane Books</title>
    @if (data) {
      <div class="flex min-h-0 flex-1 flex-col">
        <div class="flex-1 px-4 py-5 transition-opacity duration-200 ease-out group-has-[[data-filtering]]:opacity-60 sm:px-6">
          <BookGrid books={data.books} searchParams={data.searchParams} />
        </div>
        <footer class="border-divider dark:border-divider-dark mt-auto border-t px-4 py-3 sm:px-6">
          <BookPagination searchParams={data.searchParams} totalResults={data.total} />
        </footer>
      </div>
    } @else {
      <ErrorState body={error?.message} title="Can't load books">
        <a class={buttonClasses({ className: 'mt-1', size: 'sm', variant: 'secondary' })} href={props.url}>
          Try again
        </a>
      </ErrorState>
    }
  </>
}
