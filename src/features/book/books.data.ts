// The catalog's data contracts, shared by the server handler and the browser store.
import { read } from 'octane/data'
import { z } from 'zod'

const SearchParams = z.object({
  delay: z.string().optional(),
  language: z.string().optional(),
  list: z.string().optional(),
  page: z.string().optional(),
  pages: z.string().optional(),
  rating: z.string().optional(),
  search: z.string().optional(),
  year: z.string().optional(),
})

const BookSummary = z.object({
  id: z.number(),
  title: z.string(),
  image_url: z.string().nullable(),
  thumbhash: z.string().nullable(),
})

const BookDetails = BookSummary.extend({
  isbn: z.string().nullable(),
  publisher: z.string().nullable(),
  description: z.string().nullable(),
  num_pages: z.number().nullable(),
  language_code: z.string().nullable(),
  ratings_count: z.number().nullable(),
  publication_year: z.number().nullable(),
  average_rating: z.string().nullable(),
  authors: z.array(z.string()),
})

// Navigation is a full page load, so a seeded value only has to outlive hydration.
const fresh = 60_000

/** One page of the grid for the URL's search params. */
export const booksPage = read({
  name: 'books.page',
  input: SearchParams,
  output: z.array(BookSummary),
  fresh,
})

/** How many books match the filters (drives pagination). */
export const booksCount = read({
  name: 'books.count',
  input: SearchParams,
  output: z.number().int(),
  fresh,
})

/** One book's details, or null when the id is unknown. */
export const bookById = read({
  name: 'books.byId',
  input: z.object({ id: z.string(), delay: z.string().optional() }),
  output: BookDetails.nullable(),
  fresh,
})
