import { createContext, useContext } from 'octane'
import { searchParamsFromUrl, type CatalogSearch } from './search-schema'

/** The current URL's catalog params, provided by the layout from the route's `url` prop. */
export const CatalogParamsContext = createContext<CatalogSearch>({})

export function useCatalogParams(): CatalogSearch {
  return useContext(CatalogParamsContext)
}

export function paramsFromRouteUrl(url: string): CatalogSearch {
  return searchParamsFromUrl(new URL(url, 'http://localhost'))
}
