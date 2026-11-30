import { useState } from 'octane'
import { createPngDataUri } from 'unlazy/thumbhash'
import { Skeleton } from '@/components/ui/Skeleton.tsrx'
import { EMPTY_IMAGE_URL, getLargeBookImageUrl } from '@/features/book/book-constants'
import { cn } from '@/lib/utils'

type Props = {
  class?: string
  priority?: boolean
  sizes: string
  src: string | null
  thumbhash: string | null
  title: string
}

export function BookCover(props: Props) @{
  const resolved = getLargeBookImageUrl(props.src ?? EMPTY_IMAGE_URL)
  const [failedSrc, setFailedSrc] = useState<string | null>(null)
  const unavailable = failedSrc === resolved

  <div class={cn('bg-card dark:bg-card-dark relative aspect-[2/3] w-full overflow-hidden rounded-md', props.class)}>
    @if (unavailable) {
      <div
        aria-label={`Cover unavailable for ${props.title}`}
        class="text-muted absolute inset-0 flex items-center justify-center p-3 text-center text-sm"
        role="img"
      >
        Cover unavailable
      </div>
    } @else {
      <img
        alt={props.title}
        class="absolute inset-0 size-full object-cover"
        decoding="async"
        fetchPriority={props.priority ? 'high' : 'auto'}
        onError={() => setFailedSrc(resolved)}
        sizes={props.sizes}
        src={resolved}
        style={
          props.thumbhash
            ? { backgroundImage: `url("${createPngDataUri(props.thumbhash)}")`, backgroundSize: 'cover' }
            : undefined
        }
      />
    }
  </div>
}

export function BookCoverSkeleton(props: { class?: string }) @{
  <Skeleton class={cn('skeleton-subtle aspect-[2/3] w-full rounded-md', props.class)} />
}
