import type { OctaneNode } from 'octane'
import { AlertTriangle } from './icons.tsrx'

type Props = { title?: string; body?: string; compact?: boolean; children?: OctaneNode }

export function ErrorState(props: Props) @{
  const title = props.title ?? 'Something went wrong'
  @if (props.compact) {
    <div class="flex flex-col items-center gap-2 px-4 py-6 text-center">
      <AlertTriangle class="text-danger size-4" />
      <p class="text-muted text-xs">{title as string}</p>
      @if (props.body) {
        <p class="text-muted text-xs leading-5">{props.body as string}</p>
      }
      {props.children}
    </div>
  } @else {
    <div class="grid flex-1 place-items-center px-6 py-20 text-center">
      <div class="flex max-w-sm flex-col items-center gap-3">
        <AlertTriangle class="text-danger size-6" />
        <p class="text-sm font-medium text-black dark:text-white">{title as string}</p>
        @if (props.body) {
          <p class="text-muted text-sm leading-6">{props.body as string}</p>
        }
        {props.children}
      </div>
    </div>
  }
}
