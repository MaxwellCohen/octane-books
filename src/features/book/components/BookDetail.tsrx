import type { OctaneNode } from 'octane'
import { BookOpen, Building2, CalendarDays, Globe, Hash } from '@/components/ui/icons.tsrx'
import { StarRating } from '@/components/ui/StarRating.tsrx'
import type { BookDetails } from '@/features/book/book-types'
import { formatCount, getLanguageLabel } from '@/features/book/book-utils'
import { BookCover } from './BookCover.tsrx'

const DETAIL_SIZES = '(min-width: 768px) 18rem, 60vw'

function Fact(props: { children?: OctaneNode; icon: OctaneNode; label: string }) @{
  <div class="flex items-start gap-3">
    <span class="text-muted mt-0.5 shrink-0">{props.icon}</span>
    <div class="min-w-0">
      <dt class="text-muted text-xs font-semibold tracking-wide uppercase">{props.label as string}</dt>
      <dd class="mt-0.5 truncate text-sm">{props.children}</dd>
    </div>
  </div>
}

export function BookDetail(props: { book: BookDetails }) @{
  const book = props.book
  const rating = Number(book.average_rating)
  const hasRating = book.average_rating !== null && !Number.isNaN(rating)

  <article class="flex flex-col gap-8 md:flex-row md:gap-10">
    <div class="mx-auto w-40 shrink-0 sm:w-48 md:mx-0 md:w-72">
      <BookCover
        class="shadow-soft ring-divider/70 dark:ring-divider-dark/70 ring-1"
        priority
        sizes={DETAIL_SIZES}
        src={book.image_url}
        thumbhash={book.thumbhash}
        title={book.title}
      />
    </div>

    <div class="min-w-0 flex-1">
      <h1>{book.title as string}</h1>
      @if (book.authors.length > 0) {
        <p class="text-muted mt-2 text-base sm:text-lg">{book.authors.join(', ')}</p>
      }

      @if (hasRating) {
        <div class="mt-4 flex flex-wrap items-center gap-x-3 gap-y-1">
          <StarRating rating={rating} />
          <span class="text-sm font-semibold tabular-nums">{rating.toFixed(1)}</span>
          @if (book.ratings_count) {
            <span class="text-muted text-sm tabular-nums">{formatCount(book.ratings_count) + ' ratings'}</span>
          }
        </div>
      }

      @if (book.description) {
        <p class="text-muted mt-6 max-w-prose text-sm leading-7">{book.description as string}</p>
      }

      <dl class="border-divider dark:border-divider-dark mt-8 grid grid-cols-1 gap-x-8 gap-y-4 border-t pt-6 sm:grid-cols-2">
        <Fact icon={<BookOpen class="size-4" />} label="Pages">
          {book.num_pages ? book.num_pages.toLocaleString('en-US') : 'Unknown'}
        </Fact>
        <Fact icon={<Globe class="size-4" />} label="Language">
          {getLanguageLabel(book.language_code)}
        </Fact>
        <Fact icon={<CalendarDays class="size-4" />} label="Published">
          {book.publication_year ? String(book.publication_year) : 'Unknown'}
        </Fact>
        <Fact icon={<Building2 class="size-4" />} label="Publisher">
          {book.publisher ?? 'Unknown'}
        </Fact>
        <Fact icon={<Hash class="size-4" />} label="ISBN">
          <span class="font-mono text-xs">{book.isbn ?? 'None'}</span>
        </Fact>
      </dl>
    </div>
  </article>
}
