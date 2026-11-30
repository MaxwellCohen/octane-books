import { buttonClasses } from '../components/ui/button'
import { EmptyState } from '../components/ui/EmptyState.tsrx'

export function NotFound() @{
  <>
    <title>Not found · Octane Books</title>
    <EmptyState body="That page doesn't exist." title="Page not found">
      <a class={buttonClasses({ className: 'mt-1', variant: 'secondary' })} href="/">
        Back to the shelf
      </a>
    </EmptyState>
  </>
}
