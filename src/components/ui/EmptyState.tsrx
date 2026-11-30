import type { OctaneNode } from 'octane'
import { BookMark } from './BookMark.tsrx'

export function EmptyState(props: { title: string; body?: string; children?: OctaneNode }) @{
  <div class="grid flex-1 place-items-center px-6 py-20 text-center">
    <div class="flex max-w-sm flex-col items-center gap-3">
      <BookMark animated class="mb-1 size-10" />
      <p class="text-sm font-medium">{props.title as string}</p>
      @if (props.body) {
        <p class="text-muted text-sm leading-6">{props.body as string}</p>
      }
      {props.children}
    </div>
  </div>
}
