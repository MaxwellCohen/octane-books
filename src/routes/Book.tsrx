import { Hydrate } from 'octane'
import { idle } from 'octane/hydration'
import type { RenderRouteProps } from '@octanejs/vite-plugin'
import { buttonClasses } from '../components/ui/button'
import { ErrorState } from '../components/ui/ErrorState.tsrx'
import { BookDetail } from '../features/book/components/BookDetail.tsrx'
import { BookNotFound } from '../features/book/components/BookNotFound.tsrx'
import { BackLinkIsland } from '../islands/islands.tsrx'
import { readBook, readError } from '../lib/page-state'

// Static shell: the `loadBook` middleware fetched the book (and set a 404 for
// unknown ids). Only the back link hydrates, to go back in history.
export function Book(props: RenderRouteProps) @{
  const url = props.url
  const data = readBook(props.state)
  const error = readError(props.state)

  <div class="flex flex-1 flex-col px-4 py-5 sm:px-6">
    <Hydrate independent when={idle()}>
      <BackLinkIsland class="mb-6" url={url} />
    </Hydrate>
    @if (data?.book) {
      <>
        <title>{data.book.title + ' · Octane Books'}</title>
        <BookDetail book={data.book} />
      </>
    } @else if (data) {
      <>
        <title>Book not found · Octane Books</title>
        <BookNotFound />
      </>
    } @else {
      <>
        <title>Book · Octane Books</title>
        <ErrorState body={error?.message} title="Can't load this book">
          <a class={buttonClasses({ className: 'mt-1', size: 'sm', variant: 'secondary' })} href={props.url}>
            Try again
          </a>
        </ErrorState>
      </>
    }
  </div>
}
