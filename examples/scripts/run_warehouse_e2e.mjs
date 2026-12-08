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

const client = new Client({ name: 'warehouse-e2e-client', version: '1.0.0' })
await client.connect(transport)

const projPath = process.env.PLC_PROJECT_PATH || resolve(repoRoot, 'examples/plc/automated_warehouse_plc')
const scenePath = process.env.FACTORYIO_SCENE_PATH || resolve(repoRoot, 'examples/scenes/automated_warehouse_full.factoryio')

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
      names: [
        'main:System_Run',
        'main:St_Idle',
        'main:St_Load_Ext',
        'main:St_Go_Rack_Wait',
        'main:St_Rack_Ext',
        'main:St_Go_Bay_Wait',
        'main:St_Ret_Rack_Wait',
        'main:St_Ret_Ext',
        'main:St_Ret_Bay_Wait',
        'main:St_Unload_Ext',
        'main:Stored_Count',
        'Config0:Target_Pos',
        'Config0:Display_Slot',
        'Config0:Display_Stored',
      ],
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

for (let attempt = 0; attempt < 2; attempt++) {
  await call('factoryio_control', { action: 'restart_scene', scenePath, startInRunMode: true })
  await new Promise((r) => setTimeout(r, 1500))
  const s = await readFio(['At Entry', 'At Load', 'At Unload', 'At Exit'])
  if (s['At Entry'] && s['At Load'] && s['At Unload'] && s['At Exit']) break
}

const dbg = parseJson(await call('openplc_debug', { action: 'open', projectPath: projPath, idleTimeoutMs: 180000 }))

try {
  await call('factoryio_tags', { action: 'force', items: [{ name: 'Stop', value: false }, { name: 'Reset', value: true }] })
  await new Promise((r) => setTimeout(r, 400))
  await call('factoryio_tags', { action: 'release', items: [{ name: 'Stop' }, { name: 'Reset' }] })
  await new Promise((r) => setTimeout(r, 1200))

  await call('factoryio_tags', { action: 'force', items: [{ name: 'Auto', value: true }, { name: 'Manual', value: false }] })
  await call('factoryio_tags', { action: 'force', items: [{ name: 'Start', value: true }] })
  await new Promise((r) => setTimeout(r, 400))
  await call('factoryio_tags', { action: 'release', items: [{ name: 'Start' }] })

  for (let i = 0; i < 60; i++) {
    await new Promise((r) => setTimeout(r, 2500))
    const plc = await readPlc()
    console.log(`[STORE t=${((i + 1) * 2.5).toFixed(1)}s] stored=${plc.Stored_Count} target=${plc.Target_Pos}`)
    if (plc.Stored_Count >= 4) break
  }

  await call('factoryio_tags', { action: 'force', items: [{ name: 'Auto', value: false }, { name: 'Manual', value: true }] })
  for (let i = 0; i < 60; i++) {
    await new Promise((r) => setTimeout(r, 2500))
    const plc = await readPlc()
    console.log(`[RETRIEVE t=${((i + 1) * 2.5).toFixed(1)}s] stored=${plc.Stored_Count} target=${plc.Target_Pos}`)
    if (plc.Stored_Count === 0 && plc.St_Idle) break
  }
} finally {
  if (dbg?.data?.sessionId) await call('openplc_debug', { action: 'close', sessionId: dbg.data.sessionId })
  await client.close()
}
