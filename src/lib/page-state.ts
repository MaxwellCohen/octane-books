import type { BookDetails, BookSummary } from '../features/book/book-types'
import type { CatalogSearch } from './search-schema'

// Keys and shapes of the request-scoped `state` the page middlewares
// (src/server/pages.ts) hand to the static route shells.
export const HOME = 'books.home'
export const BOOK = 'books.book'
export const ERROR = 'books.error'

export type HomeData = { books: BookSummary[]; searchParams: CatalogSearch; total: number }
export type BookData = { book: BookDetails | null }
export type PageError = { message: string }

// Read through plain functions: the islands-shell checker treats any `.get()`
// in a shell component as a (non-live) signal read, including `Map#get`.
type State = Map<string, unknown> | undefined
export const readHome = (state: State) => state?.get(HOME) as HomeData | undefined
export const readBook = (state: State) => state?.get(BOOK) as BookData | undefined
export const readError = (state: State) => state?.get(ERROR) as PageError | undefined
