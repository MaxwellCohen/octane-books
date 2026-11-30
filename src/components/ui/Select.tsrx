import type { OctaneNode } from 'octane'
import { cn } from '../../lib/utils'
import { ChevronDown } from './icons.tsrx'

type Props = {
  children?: OctaneNode
  class?: string
  id?: string
  value?: string
  onChange?: (event: Event & { currentTarget: HTMLSelectElement }) => void
}

export function Select(props: Props) @{
  <span class="relative block min-w-0">
    <select
      class={cn(
        'border-divider focus:border-accent focus:ring-accent/25 dark:border-divider-dark disabled:bg-card disabled:text-muted dark:disabled:bg-card-dark w-full appearance-none rounded-md border bg-white px-3 py-2 pr-8 text-sm text-black transition-colors focus:ring-2 focus:outline-none disabled:cursor-not-allowed disabled:opacity-60 dark:bg-[#1c1c1c] dark:text-white',
        props.class,
      )}
      id={props.id}
      onChange={props.onChange}
      value={props.value}
    >
      {props.children}
    </select>
    <ChevronDown class="text-muted pointer-events-none absolute top-1/2 right-2.5 size-4 -translate-y-1/2" />
  </span>
}
