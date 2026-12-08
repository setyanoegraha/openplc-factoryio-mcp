import { dirname, resolve } from 'node:path'
import { fileURLToPath } from 'node:url'
import { Client } from '@modelcontextprotocol/sdk/client/index.js'
import { StdioClientTransport } from '@modelcontextprotocol/sdk/client/stdio.js'

const here = dirname(fileURLToPath(import.meta.url))
const repoRoot = resolve(here, '../..')

const transport = new StdioClientTransport({
  command: 'node',
  args: [resolve(repoRoot, 'dist/index.js')],
  env: {
    ...process.env,
    OPENPLC_WORKSPACE_ROOT: process.env.OPENPLC_WORKSPACE_ROOT || resolve(repoRoot, 'examples/plc'),
  },
})

const client = new Client({ name: 'sorting-e2e-client', version: '1.0.0' })
await client.connect(transport)

const projPath = process.env.PLC_PROJECT_PATH || resolve(repoRoot, 'examples/plc/sorting_station_plc')
const scenePath = process.env.FACTORYIO_SCENE_PATH || resolve(repoRoot, 'examples/scenes/sorting_station_full.factoryio')

async function call(name, args) {
  const res = await client.callTool({ name, arguments: args })
  if (res.isError) console.error(`ERR ${name}:`, res.content)
  return res
}

function parseJson(res) {
  const txt = res.content?.find((c) => c.type === 'text')?.text
  return txt ? JSON.parse(txt) : null
}

async function readPlc() {
  const r = parseJson(
    await call('openplc_debug', {
      action: 'read',
      names: ['main:System_Run', 'Config0:Stop_Btn_NC', 'Config0:EStop_NC', 'Config0:Vision_Val', 'Config0:Counter_1', 'Config0:Counter_2', 'Config0:Counter_3', 'Config0:Counter_Total'],
    }),
  )
  const map = {}
  for (const v of r?.data?.values ?? []) map[v.name.split(':').pop()] = v.value
  return map
}

async function readFio(names) {
  const r = parseJson(await call('factoryio_tags', { action: 'read', items: names.map((n) => ({ name: n })) }))
  const map = {}
  for (const t of r?.data ?? []) map[t.name] = t.value
  return map
}

await call('factoryio_control', { action: 'restart_scene', scenePath, startInRunMode: true })
const dbg = parseJson(await call('openplc_debug', { action: 'open', projectPath: projPath, idleTimeoutMs: 120000 }))

try {
  console.log('INITIAL PLC:', await readPlc())
  await call('factoryio_tags', { action: 'force', items: [{ name: 'Start', value: true }] })
  await new Promise((r) => setTimeout(r, 400))
  await call('factoryio_tags', { action: 'release', items: [{ name: 'Start' }] })

  for (let i = 0; i < 4; i++) {
    await new Promise((r) => setTimeout(r, 7000))
    console.log(`TICK ${(i + 1) * 7}s PLC:`, await readPlc())
    console.log(`TICK ${(i + 1) * 7}s FIO:`, await readFio(['Counter 1', 'Counter 2', 'Counter 3', 'Counter Total']))
  }

  await call('factoryio_tags', { action: 'force', items: [{ name: 'Reset', value: true }] })
  await new Promise((r) => setTimeout(r, 400))
  await call('factoryio_tags', { action: 'release', items: [{ name: 'Reset' }] })
  console.log('AFTER RESET FIO:', await readFio(['Counter 1', 'Counter 2', 'Counter 3', 'Counter Total']))
} finally {
  if (dbg?.data?.sessionId) await call('openplc_debug', { action: 'close', sessionId: dbg.data.sessionId })
  await client.close()
}
