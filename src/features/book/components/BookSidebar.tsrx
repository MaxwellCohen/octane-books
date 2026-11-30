import { ThemeToggle } from '../../../components/theme/ThemeToggle.tsrx'
import { Button } from '../../../components/ui/Button.tsrx'
import { ErrorState } from '../../../components/ui/ErrorState.tsrx'
import { GitHubIcon } from '../../../components/ui/GitHubIcon.tsrx'
import { ApiDelay } from './ApiDelay.tsrx'
import { BookFilters } from './BookFilters.tsrx'
import { HomeLink } from './HomeLink.tsrx'

function CatalogSize() @{
  <div>
    <p class="text-2xl font-semibold tracking-tight tabular-nums">2M+</p>
    <p class="text-muted mt-1 text-xs leading-5">books from Goodreads. Built on Octane.</p>
  </div>
}

export function BookSidebar(props: { idPrefix: string; mobile?: boolean }) @{
  <>
    <div class="flex items-center justify-between gap-2">
      <HomeLink />
    </div>
    <div class="border-divider dark:border-divider-dark mt-6 border-b pb-5">
      <CatalogSize />
    </div>
    <div class="mt-5 mb-4">
      <ApiDelay idPrefix={props.idPrefix} />
    </div>
    <p class="text-muted mb-4 text-xs font-semibold tracking-wide uppercase">Filters</p>
    @try {
      <BookFilters idPrefix={props.idPrefix} />
    } @catch (_error, reset) {
      <ErrorState compact title="Filters unavailable">
        <Button class="mt-1" onClick={() => reset()} size="sm" variant="secondary">
          Try again
        </Button>
      </ErrorState>
    }
    @if (!props.mobile) {
      <div class="border-divider dark:border-divider-dark mt-4 flex items-center justify-between gap-2 border-t pt-4">
        <ThemeToggle variant="inline" />
        <a
          aria-label="View source on GitHub"
          class="text-muted rounded-full p-1.5 transition-colors hover:text-black dark:hover:text-white"
          href="https://github.com/MaxwellCohen/octane-books"
          rel="noopener noreferrer"
          target="_blank"
        >
          <GitHubIcon class="size-4" />
        </a>
      </div>
    }
  </>
}
