import { useState } from 'octane'
import { Button } from '../../../components/ui/Button.tsrx'
import { inputClasses } from '../../../components/ui/input'
import { Range } from '../../../components/ui/Range.tsrx'
import { Select } from '../../../components/ui/Select.tsrx'
import {
  LANGUAGES,
  LISTS,
  MAX_PAGES,
  MAX_RATING,
  MAX_YEAR,
  MIN_PAGES,
  MIN_RATING,
  MIN_YEAR,
  PAGE_FILTER_VALUES,
  RATING_FILTER_VALUES,
  YEAR_FILTER_VALUES,
} from '../book-constants'
import { useCatalogParams } from '../../../lib/catalog-context'
import { replaceCatalog, useNavigationPending } from '../../../lib/navigation'
import { withFilters, type SearchParams } from '../../../lib/url-state'

export function BookFilters(props: { idPrefix: string }) @{
  const current = useCatalogParams()
  const pending = useNavigationPending()
  // Optimistic copy: shows the chosen values until the next document replaces this one.
  const [filters, setFilters] = useState<SearchParams>(current)
  const [committing, setCommitting] = useState(false)

  const activeCount = Object.entries(filters).filter(
    ([key, value]) => key !== 'page' && key !== 'delay' && Boolean(value),
  ).length

  function go(next: SearchParams) {
    setFilters(next)
    setCommitting(true)
    replaceCatalog(next)
  }

  function commit(patch: Partial<SearchParams>) {
    go(withFilters(filters, patch))
  }

  <div class="flex min-h-0 flex-1 flex-col" data-filtering={committing && pending ? '' : undefined}>
    <div class="min-h-0 flex-1 touch-pan-y [scrollbar-gutter:stable] overflow-x-hidden overflow-y-auto overscroll-contain px-1 pb-6">
      <div class="flex flex-col gap-6">
        <Range
          hint={
            <>
              <span>{String(MIN_YEAR)}</span>
              <span>{String(MAX_YEAR)}</span>
            </>
          }
          id={`${props.idPrefix}-filter-year`}
          label="Published before"
          onValueChange={(value: number) => commit({ year: value === MAX_YEAR ? undefined : String(value) })}
          readout={(value: number) => (value === MAX_YEAR ? 'Any year' : String(value))}
          value={Number(filters.year ?? MAX_YEAR)}
          values={YEAR_FILTER_VALUES}
        />

        <Range
          hint={
            <>
              <span>Any</span>
              <span>{MAX_RATING + ' stars'}</span>
            </>
          }
          id={`${props.idPrefix}-filter-rating`}
          label="Minimum rating"
          onValueChange={(value: number) => commit({ rating: value === MIN_RATING ? undefined : String(value) })}
          readout={(value: number) => (value === MIN_RATING ? 'Any rating' : `${value}+`)}
          value={Number(filters.rating ?? MIN_RATING)}
          values={RATING_FILTER_VALUES}
        />

        <Range
          hint={
            <>
              <span>{String(MIN_PAGES)}</span>
              <span>{String(MAX_PAGES)}</span>
            </>
          }
          id={`${props.idPrefix}-filter-pages`}
          label="Max pages"
          onValueChange={(value: number) => commit({ pages: value === MAX_PAGES ? undefined : String(value) })}
          readout={(value: number) => (value === MAX_PAGES ? 'Any length' : String(value))}
          value={Number(filters.pages ?? MAX_PAGES)}
          values={PAGE_FILTER_VALUES}
        />

        <div class="flex flex-col gap-2">
          <label class="text-muted text-xs font-semibold tracking-wide uppercase" htmlFor={`${props.idPrefix}-filter-language`}>
            Language
          </label>
          <Select
            id={`${props.idPrefix}-filter-language`}
            onChange={(event: Event & { currentTarget: HTMLSelectElement }) =>
              commit({ language: event.currentTarget.value })
            }
            value={filters.language ?? 'en'}
          >
            @for (const language of LANGUAGES; key language.value) {
              <option value={language.value}>{language.label as string}</option>
            }
          </Select>
        </div>

        <fieldset class="flex flex-col gap-2">
          <legend class="text-muted mb-2 text-xs font-semibold tracking-wide uppercase">Book lists</legend>
          @for (const list of LISTS; key list.name) {
            <label class="hover:bg-card dark:hover:bg-card-dark -mx-2 flex cursor-pointer items-center gap-2.5 rounded-md px-2 py-1.5 text-sm transition-colors">
              <input
                checked={filters.list === list.slug}
                class={inputClasses.checkbox}
                onChange={() => commit({ list: filters.list === list.slug ? undefined : list.slug })}
                type="checkbox"
              />
              {list.name as string}
            </label>
          }
        </fieldset>
      </div>
    </div>

    @if (activeCount > 0) {
      <div class="border-divider dark:border-divider-dark border-t pt-3">
        <Button class="w-full" onClick={() => go(filters.delay ? { delay: filters.delay } : {})} variant="secondary">
          Clear all filters
        </Button>
      </div>
    }
  </div>
}
