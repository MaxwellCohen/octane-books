import type { OctaneNode } from 'octane'
import { buttonClasses, type ButtonSize, type ButtonVariant } from './button'

type Props = {
  children?: OctaneNode
  class?: string
  variant?: ButtonVariant
  size?: ButtonSize
  type?: 'button' | 'submit'
  disabled?: boolean
  onClick?: (event: MouseEvent) => void
  'aria-label'?: string
}

export function Button(props: Props) @{
  <button
    aria-label={props['aria-label']}
    class={buttonClasses({ className: props.class, size: props.size, variant: props.variant })}
    disabled={props.disabled}
    onClick={props.onClick}
    type={props.type ?? 'button'}
  >
    {props.children}
  </button>
}
