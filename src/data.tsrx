// The one door between the browser store and the server handler.
module server {
  import type { ServerCallContext } from 'octane/server'
  import { handler } from './server/data.ts'

  export async function data(request: string, call: ServerCallContext) {
    return handler.serve(request, call)
  }
}

import { data } from 'server'

export { data }
