import type { OctaneNode } from 'octane'
import { cn } from '@/lib/utils'
import { Monitor, Moon, Sun } from '@/components/ui/icons.tsrx'
import { setTheme, useTheme } from './theme'

function ToggleButton(props: { active: boolean; children?: OctaneNode; label: string; onClick: () => void }) @{
  <button
    aria-label={props.label}
    aria-pressed={props.active}
    class={cn(
      'rounded-full p-1.5 transition-colors',
      props.active
        ? 'bg-card dark:bg-card-dark text-black dark:text-white'
        : 'text-muted hover:text-black dark:hover:text-white',
    )}
    onClick={props.onClick}
    type="button"
  >
    {props.children}
  </button>
}

export function ThemeToggle(props: { variant?: 'inline' | 'pill' }) @{
  const active = useTheme()
  <div
    class={
      props.variant === 'inline'
        ? 'inline-flex items-center gap-0.5'
        : 'border-divider dark:border-divider-dark inline-flex items-center rounded-full border p-0.5'
    }
  >
    <ToggleButton active={active === 'light'} label="Light mode" onClick={() => setTheme('light')}>
      <Sun class="size-4" />
    </ToggleButton>
    <ToggleButton active={active === 'dark'} label="Dark mode" onClick={() => setTheme('dark')}>
      <Moon class="size-4" />
    </ToggleButton>
    <ToggleButton active={active === 'system'} label="System theme" onClick={() => setTheme('system')}>
      <Monitor class="size-4" />
    </ToggleButton>
  </div>
}
