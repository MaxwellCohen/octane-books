import { useEffect, useRef } from 'octane'
import { IconButton } from '../../../components/ui/IconButton.tsrx'
import { Search as SearchIcon, X } from '../../../components/ui/icons.tsrx'
import { inputClasses } from '../../../components/ui/input'
import { Spinner } from '../../../components/ui/Spinner.tsrx'
import { useCatalogParams } from '../../../lib/catalog-context'
import { replaceCatalog, useNavigationPending } from '../../../lib/navigation'
import { withFilters } from '../../../lib/url-state'
import { cn } from '../../../lib/utils'

const DEBOUNCE_MS = 220

export function BookSearch() @{
  const current = useCatalogParams()
  const pending = useNavigationPending()
  const inputRef = useRef<HTMLInputElement | null>(null)
  const timerRef = useRef<ReturnType<typeof setTimeout> | null>(null)

  useEffect(
    () => () => {
      if (timerRef.current) clearTimeout(timerRef.current)
    },
    [],
  )

  function navigate(value: string) {
    const query = value.trim()
    if (query === (current.search ?? '')) return
    replaceCatalog(withFilters(current, { search: query || undefined }))
  }

  <form
    aria-busy={pending}
    class="relative flex-1"
    data-filtering={pending ? '' : undefined}
    onSubmit={(event: SubmitEvent) => {
      event.preventDefault()
      if (timerRef.current) clearTimeout(timerRef.current)
      navigate(inputRef.current?.value ?? '')
    }}
    role="search"
  >
    <label class="sr-only" htmlFor="book-search">
      Search books
    </label>
    <span
      aria-hidden="true"
      class="text-muted pointer-events-none absolute top-1/2 left-3.5 flex size-4 -translate-y-1/2 items-center justify-center"
    >
      @if (pending) {
        <Spinner class="size-4" />
      } @else {
        <SearchIcon class="size-4" />
      }
    </span>
    <input
      class={cn(inputClasses.search, 'peer')}
      defaultValue={current.search ?? ''}
      id="book-search"
      name="search"
      onInput={(event: Event & { currentTarget: HTMLInputElement }) => {
        const { value } = event.currentTarget
        if (timerRef.current) clearTimeout(timerRef.current)
        timerRef.current = setTimeout(() => navigate(value), DEBOUNCE_MS)
      }}
      placeholder="Search books…"
      ref={inputRef}
      type="search"
    />
    <IconButton
      class="absolute top-1/2 right-1.5 -translate-y-1/2 peer-placeholder-shown:hidden"
      label="Clear search"
      onClick={() => {
        if (timerRef.current) clearTimeout(timerRef.current)
        if (inputRef.current) inputRef.current.value = ''
        navigate('')
        inputRef.current?.focus()
      }}
    >
      <X class="size-4" />
    </IconButton>
  </form>
}
