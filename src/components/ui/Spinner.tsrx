import { cn } from '../../lib/utils'
import { LoaderCircle } from './icons.tsrx'

export function Spinner(props: { class?: string }) @{
  <LoaderCircle class={cn('size-4 shrink-0 animate-spin', props.class)} />
}
