import { useSyncExternalStore } from 'octane'

// Replaces next-themes: the choice lives in localStorage('theme'), the inline
// script in index.html applies it before paint, and this store keeps it in sync.
export type Theme = 'light' | 'dark' | 'system'

const listeners = new Set<() => void>()

function readTheme(): Theme {
  try {
    const stored = localStorage.getItem('theme')
    return stored === 'light' || stored === 'dark' ? stored : 'system'
  } catch {
    return 'system'
  }
}

function apply(theme: Theme) {
  const dark = theme === 'dark' || (theme === 'system' && matchMedia('(prefers-color-scheme: dark)').matches)
  // Like next-themes' disableTransitionOnChange: no colour transitions mid-switch.
  const style = document.createElement('style')
  style.textContent = '*,*::before,*::after{transition:none!important}'
  document.head.appendChild(style)
  document.documentElement.classList.toggle('dark', dark)
  document.documentElement.style.colorScheme = dark ? 'dark' : 'light'
  getComputedStyle(document.body)
  setTimeout(() => style.remove(), 1)
}

function subscribe(listener: () => void) {
  listeners.add(listener)
  const media = matchMedia('(prefers-color-scheme: dark)')
  const onSystemChange = () => {
    if (readTheme() === 'system') apply('system')
  }
  media.addEventListener('change', onSystemChange)
  return () => {
    listeners.delete(listener)
    media.removeEventListener('change', onSystemChange)
  }
}

export function setTheme(theme: Theme) {
  try {
    localStorage.setItem('theme', theme)
  } catch {}
  apply(theme)
  for (const listener of listeners) listener()
}

/** The stored theme in the browser; `undefined` on the server and during hydration. */
export function useTheme(): Theme | undefined {
  return useSyncExternalStore(subscribe, readTheme, () => undefined)
}
