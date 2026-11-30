import type { OctaneNode } from 'octane'
import { cn } from '../../lib/utils'

const base =
  'text-muted hover:bg-card focus-visible:ring-accent/40 dark:hover:bg-card-dark inline-flex shrink-0 items-center justify-center rounded-md transition-colors hover:text-black focus-visible:ring-2 focus-visible:outline-none disabled:cursor-not-allowed disabled:opacity-50 dark:hover:text-white'

const sizes = { default: 'size-8', sm: 'size-7' }

type Props = {
  children?: OctaneNode
  class?: string
  label: string
  size?: 'default' | 'sm'
  onClick?: (event: MouseEvent) => void
}

export function IconButton(props: Props) @{
  <button
    aria-label={props.label}
    class={cn(base, sizes[props.size ?? 'default'], props.class)}
    onClick={props.onClick}
    type="button"
  >
    {props.children}
  </button>
}
