import { useState } from 'octane'
import { Range } from '../../../components/ui/Range.tsrx'
import { useCatalogParams } from '../../../lib/catalog-context'
import { replaceCatalog, useNavigationPending } from '../../../lib/navigation'
import { API_DELAY_VALUES, formatApiDelay, getApiDelayMs, type SearchParams } from '../../../lib/url-state'

export function ApiDelay(props: { idPrefix: string }) @{
  const current = useCatalogParams()
  const pending = useNavigationPending()
  const [value, setValue] = useState(getApiDelayMs(current))
  const [committing, setCommitting] = useState(false)

  function commit(next: number) {
    setValue(next)
    setCommitting(true)
    const params: SearchParams = { ...current, delay: next === 0 ? undefined : String(next) }
    if (!params.delay) delete params.delay
    replaceCatalog(params)
  }

  <div data-filtering={committing && pending ? '' : undefined}>
    <Range
      hint={
        <>
          <span>Off</span>
          <span>3s</span>
        </>
      }
      id={`${props.idPrefix}-api-delay`}
      label="API delay"
      onValueChange={commit}
      readout={formatApiDelay}
      value={value}
      values={API_DELAY_VALUES}
    />
  </div>
}
