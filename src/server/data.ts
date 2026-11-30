// Server only: answers the contracts in books.data.ts from Postgres (or the preview catalog).
import { createDataHandler } from 'octane/data/server'
import { getBookById, getBooksCount, getBooksPage } from '../features/book/book-queries.server'
import { toBookFilters, toBookQuery } from '../features/book/book-utils'
import { bookById, booksCount, booksPage } from '../features/book/books.data'
import { waitForApiDelay } from '../lib/api-delay'
import { getApiDelayMs } from '../lib/url-state'

export const handler = createDataHandler({}, (handle) => [
  handle(booksPage, async (params) => {
    await waitForApiDelay(getApiDelayMs(params))
    return getBooksPage(toBookQuery(params))
  }),
  handle(booksCount, async (params) => {
    await waitForApiDelay(getApiDelayMs(params))
    return getBooksCount(toBookFilters(toBookQuery(params)))
  }),
  handle(bookById, async ({ id, delay }) => {
    await waitForApiDelay(getApiDelayMs({ delay }))
    return getBookById(id)
  }),
])
