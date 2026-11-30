import { cn } from '../../lib/utils'
import { Star } from './icons.tsrx'

const STARS = [0, 1, 2, 3, 4]

export function StarRating(props: { class?: string; rating: number }) @{
  const rounded = Math.round(props.rating * 2) / 2
  <span
    aria-label={`Rated ${props.rating.toFixed(1)} out of 5`}
    class={cn('inline-flex items-center gap-0.5', props.class)}
    role="img"
  >
    @for (const index of STARS; key index) {
      const filled = index + 1 <= rounded
      const half = !filled && index + 0.5 === rounded
      <Star
        class={cn(
          'size-4',
          filled || half ? 'text-warning fill-current' : 'text-divider dark:text-divider-dark fill-current',
        )}
        strokeWidth={0}
      />
    }
  </span>
}
