import { execFile } from 'node:child_process'
import { readFileSync, unlinkSync } from 'node:fs'
import { tmpdir } from 'node:os'
import { join } from 'node:path'
import { promisify } from 'node:util'

const execFileAsync = promisify(execFile)

/** Capture the active Factory I/O X11 window (or full display fallback) via xdotool + maim. */
export async function captureFactoryIoWindow(): Promise<{ base64Png: string; windowId?: string }> {
  const display = process.env.DISPLAY || ':0'
  const env = { ...process.env, DISPLAY: display }
  let windowId: string | undefined

  try {
    const { stdout } = await execFileAsync('xdotool', ['search', '--name', 'Factory I/O'], { env, timeout: 3000 })
    const ids = stdout.trim().split('\n').filter(Boolean)
    if (ids.length > 0) {
      windowId = ids[ids.length - 1]
    }
  } catch {
    // Fall back to full display capture if window lookup fails.
  }

  const outFile = join(tmpdir(), `factoryio-capture-${Date.now()}.png`)
  try {
    const args = windowId ? ['-i', windowId, outFile] : [outFile]
    await execFileAsync('maim', args, { env, timeout: 5000 })
    const buf = readFileSync(outFile)
    return { base64Png: buf.toString('base64'), windowId }
  } finally {
    try {
      unlinkSync(outFile)
    } catch {
      // Ignore cleanup error.
    }
  }
}
