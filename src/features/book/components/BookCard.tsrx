import type { BookSummary } from '@/features/book/book-types'
import { buildHref, type SearchParams } from '@/lib/url-state'
import { BookCover, BookCoverSkeleton } from './BookCover.tsrx'

const GRID_SIZES =
  '(min-width: 1280px) 14vw, (min-width: 1024px) 16vw, (min-width: 768px) 20vw, (min-width: 640px) 25vw, 33vw'

export function BookCard(props: { book: BookSummary; priority: boolean; searchParams: SearchParams }) @{
  const back = buildHref(props.searchParams)
  const href = back === '/' ? `/${props.book.id}` : `/${props.book.id}?${back.slice(2)}`

  <a
    class="focus-visible:ring-action focus-visible:ring-offset-surface dark:focus-visible:ring-offset-surface-dark group relative block rounded-md transition-transform duration-200 ease-out hover:z-10 hover:scale-[1.04] focus-visible:ring-2 focus-visible:ring-offset-2 focus-visible:outline-none"
    href={href}
  >
    <BookCover
      class="group-hover:shadow-soft transition-shadow"
      priority={props.priority}
      sizes={GRID_SIZES}
      src={props.book.image_url}
      thumbhash={props.book.thumbhash}
      title={props.book.title}
    />
    <span class="sr-only">{props.book.title as string}</span>
  </a>
}

export function BookCardSkeleton() @{
  <BookCoverSkeleton />
}
