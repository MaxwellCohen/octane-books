import { Hydrate, preload, type OctaneNode } from 'octane'
import { idle, interaction, visible } from 'octane/hydration'
import geistWoff2 from '@fontsource-variable/geist/files/geist-latin-wght-normal.woff2?url'
import { DesktopSidebarIsland, MobileSidebarIsland, SearchIsland } from './islands/islands.tsrx'

type Props = { children?: OctaneNode; params: Record<string, string>; url: string }

// A static shell (the routes are `hydrate: 'islands'`): this markup renders on
// the server and is never hydrated. Only the <Hydrate independent> islands load JS.
export function Layout(props: Props) @{
  // Islands may capture plain data only (not the whole `props`, which holds the server `state` Map).
  const url = props.url
  // Self-hosted Geist: start the font download with the HTML, not after the CSS.
  preload(geistWoff2, { as: 'font', type: 'font/woff2', crossOrigin: 'anonymous' })

  <div class="group flex min-h-dvh">
    <aside
      class="border-divider bg-surface dark:border-divider-dark dark:bg-surface-dark sticky top-0 hidden h-dvh w-72 shrink-0 flex-col border-r px-5 py-5 md:flex"
      style={{ viewTransitionName: 'sidebar' }}
    >
      <Hydrate independent when={visible()}>
        <DesktopSidebarIsland url={url} />
      </Hydrate>
    </aside>

    <div class="flex min-w-0 flex-1 flex-col">
      <header
        class="border-divider bg-surface/80 dark:border-divider-dark dark:bg-surface-dark/80 sticky top-0 z-20 flex items-center gap-2 border-b px-4 py-3 backdrop-blur-md backdrop-saturate-150 sm:gap-3 sm:px-6"
        style={{ viewTransitionName: 'site-header' }}
      >
        <Hydrate independent when={interaction()}>
          <MobileSidebarIsland url={url} />
        </Hydrate>
        <Hydrate independent when={interaction()} prefetch={idle()}>
          <SearchIsland url={url} />
        </Hydrate>
      </header>

      <main class="flex min-w-0 flex-1 flex-col">{props.children}</main>
    </div>
  </div>
}
