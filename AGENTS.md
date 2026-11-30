# Agent notes

- Octane is new and differs from React in places. Read `node_modules/octane/README.md` and https://octanejs.dev/llms.txt before changing components.
- Components are `.tsrx`: `@{ … }` bodies, `@if`/`@for`/`@try` template control flow, `class` (not `className`), `onInput` for text inputs (`onChange` is the native change event). Contexts render as `<Ctx value={…}>`; `Ctx.Provider` is a compile error.
- Text holes need a string type: `{value as string}` or `{String(n)}`.
- Files imported by `octane.config.ts` (`src/server/*`, `src/lib/*.ts`, `src/features/book/*.ts`) use relative imports: the config loader does not apply the `@/` alias.
- Ports deploy only through git (pushes to `main`/`optimized`); never deploy from the CLI.
- Never commit `.env` or print `POSTGRES_URL`.
