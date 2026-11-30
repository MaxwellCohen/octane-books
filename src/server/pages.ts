import type { Middleware } from '@octanejs/vite-plugin'
import { getBookById, getBooksCount, getBooksPage } from '../features/book/book-queries.server'
import { toBookFilters, toBookQuery } from '../features/book/book-utils'
import { waitForApiDelay } from '../lib/api-delay'
import { BOOK, ERROR, HOME, type BookData, type HomeData, type PageError } from '../lib/page-state'
import { searchParamsFromUrl } from '../lib/search-schema'
import { DOCUMENT_CACHE_CONTROL, NO_STORE_CACHE_CONTROL } from '../lib/server/catalog-cache'
import { getApiDelayMs } from '../lib/url-state'

// The routes are `hydrate: 'islands'`: their shell renders once on the server
// and never runs in the browser, so it has nothing to suspend on or re-read.
// These `before` middlewares load each page's data (through the catalog cache)
// and pass it to the shell in the request-scoped `state` map.

function withStatus(page: Response, status: number) {
  return new Response(page.body, { status, statusText: '', headers: page.headers })
}

function message(error: unknown) {
  return error instanceof Error ? error.message : String(error)
}

export const loadHome: Middleware = async (context, next) => {
  const searchParams = searchParamsFromUrl(context.url)
  try {
    await waitForApiDelay(getApiDelayMs(searchParams))
    const query = toBookQuery(searchParams)
    const [books, total] = await Promise.all([getBooksPage(query), getBooksCount(toBookFilters(query))])
    context.state.set(HOME, { books, searchParams, total } satisfies HomeData)
  } catch (error) {
    console.error(error)
    context.state.set(ERROR, { message: message(error) } satisfies PageError)
    return withStatus(await next(), 500)
  }
  return next()
}

export const loadBook: Middleware = async (context, next) => {
  let book: BookData['book']
  try {
    await waitForApiDelay(getApiDelayMs(searchParamsFromUrl(context.url)))
    book = await getBookById(context.params.id ?? '')
    context.state.set(BOOK, { book } satisfies BookData)
  } catch (error) {
    console.error(error)
    context.state.set(ERROR, { message: message(error) } satisfies PageError)
    return withStatus(await next(), 500)
  }
  const page = await next()
  // Unknown ids answer with a real 404 (the page renders "Book not found").
  return book ? page : withStatus(page, 404)
}

/**
 * Document Cache-Control, the same policy as react-router-books/optimized:
 * browsers always revalidate; shared caches keep a 200 for 5 minutes and serve
 * it stale for an hour while refetching. Anything else is never shared-cached.
 */
export const cacheHeaders: Middleware = async (_context, next) => {
  const response = await next()
  if (!response.headers.get('content-type')?.includes('text/html')) return response
  const headers = new Headers(response.headers)
  headers.set('Cache-Control', response.status === 200 ? DOCUMENT_CACHE_CONTROL : NO_STORE_CACHE_CONTROL)
  return new Response(response.body, { status: response.status, statusText: response.statusText, headers })
}
