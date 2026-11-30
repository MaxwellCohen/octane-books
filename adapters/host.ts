export type Host = 'cloudflare' | 'netlify' | 'node' | 'vercel'

/** The deploy target for this build, from the flags each host's CI sets. */
export function buildHost(env: Record<string, string | undefined> = process.env): Host {
  if (env.CLOUDFLARE || env.WORKERS_CI) return 'cloudflare'
  if (env.VERCEL) return 'vercel'
  if (env.NETLIFY) return 'netlify'
  return 'node'
}
