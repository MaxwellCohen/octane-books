import { useState, type OctaneNode } from 'octane'
import { cn } from '../../lib/utils'

type Props = {
  class?: string
  hint?: OctaneNode
  id: string
  label: string
  /** Called once the thumb is released (native `change`): each value is a page load. */
  onValueChange: (value: number) => void
  /** Readout for a value; shown live while dragging. */
  readout?: (value: number) => string
  value: number
  values: readonly number[]
}

function closestIndex(values: readonly number[], value: number) {
  return values.reduce(
    (closest, option, index) => (Math.abs(option - value) < Math.abs(values[closest] - value) ? index : closest),
    0,
  )
}

export function Range(props: Props) @{
  // While dragging, show the value under the thumb; commit on release.
  const [dragging, setDragging] = useState<number | null>(null)
  const shown = dragging ?? props.value
  const readout = props.readout ? props.readout(shown) : String(shown)

  <div class="flex flex-col gap-2">
    <div class="flex items-baseline justify-between gap-2">
      <label class="text-muted text-xs font-semibold tracking-wide uppercase" htmlFor={props.id}>
        {props.label as string}
      </label>
      <span class="text-sm font-medium text-black tabular-nums dark:text-white">{readout as string}</span>
    </div>
    <input
      class={cn(
        'focus-visible:ring-accent/30 cursor-pointer rounded-full focus-visible:ring-2 focus-visible:outline-none',
        props.class,
      )}
      id={props.id}
      max={props.values.length - 1}
      min={0}
      onChange={(event: Event & { currentTarget: HTMLInputElement }) =>
        props.onValueChange(props.values[Number(event.currentTarget.value)])
      }
      onInput={(event: Event & { currentTarget: HTMLInputElement }) =>
        setDragging(props.values[Number(event.currentTarget.value)])
      }
      step={1}
      type="range"
      value={closestIndex(props.values, shown)}
    />
    @if (props.hint) {
      <div class="text-muted flex justify-between text-[11px] tabular-nums">{props.hint}</div>
    }
  </div>
}
