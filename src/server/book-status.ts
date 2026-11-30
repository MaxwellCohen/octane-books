import type { Middleware } from '@octanejs/vite-plugin'
import { getBookById } from '../features/book/book-queries.server'

/**
 * Octane sets the response status from the route (default 200) before it
 * streams, so an unknown id needs this check to answer with a real 404. The
 * page itself renders "Book not found" from the same (cached) lookup.
 */
export const bookStatus: Middleware = async (context, next) => {
  const [book, page] = await Promise.all([getBookById(context.params.id ?? ''), next()])
  return book ? page : new Response(page.body, { status: 404, headers: page.headers })
}
