import { useDataStore, useRead } from 'octane/data/octane'
import { Button } from '@/components/ui/Button.tsrx'
import { ErrorState } from '@/components/ui/ErrorState.tsrx'
import { bookById } from '@/features/book/books.data'
import { BackToBooksLink } from '@/features/book/components/BackToBooksLink.tsrx'
import { BookDetail } from '@/features/book/components/BookDetail.tsrx'
import { BookNotFound } from '@/features/book/components/BookNotFound.tsrx'
import { paramsFromRouteUrl } from '@/lib/catalog-context'

function BookBody(props: { delay?: string; id: string }) @{
  const book = useRead(useDataStore().read(bookById, { id: props.id, delay: props.delay }))

  @if (book) {
    <>
      <title>{book.title + ' · Octane Books'}</title>
      <BookDetail book={book} />
    </>
  } @else {
    <>
      <title>Book not found · Octane Books</title>
      <BookNotFound />
    </>
  }
}

export function Book(props: { params: Record<string, string>; url: string }) @{
  const { delay } = paramsFromRouteUrl(props.url)

  // The book is awaited by the route's `before` middleware (book-status.ts) too,
  // so unknown ids answer with a real HTTP 404.
  <div class="flex flex-1 flex-col px-4 py-5 sm:px-6">
    <BackToBooksLink class="mb-6" />
    @try {
      <BookBody delay={delay} id={props.params.id} />
    } @pending {
      <title>Book · Octane Books</title>
    } @catch (error) {
      <ErrorState body={error instanceof Error ? error.message : undefined} title="Can't load this book">
        <Button class="mt-1" onClick={() => window.location.reload()} size="sm" variant="secondary">
          Try again
        </Button>
      </ErrorState>
    }
  </div>
}
