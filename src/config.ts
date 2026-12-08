import { existsSync, realpathSync } from 'node:fs'
import { homedir } from 'node:os'
import { dirname, isAbsolute, join, relative, resolve } from 'node:path'

export interface ServerConfig {
  openplcCliBin: string
  openplcAppImagePath: string
  openplcUserData: string
  openplcRuntimeHost: string
  openplcRuntimePort: number
  openplcUser: string
  openplcPassword: string
  workspaceRoot: string
  factoryioBin: string
  factoryioDir: string
  factoryioScenesDir: string
  factoryioUserDocsDir: string
  factoryioMyScenesDir: string
  factoryioWebApiUrl: string
}

/** Resolve configuration strictly from environment variables and standard local paths. */
export function loadConfig(): ServerConfig {
  const home = homedir()
  const factoryioDir = process.env.FACTORYIO_DIR || join(home, 'Applications', 'Factory IO')
  const factoryioUserDocsDir =
    process.env.FACTORYIO_PREFIX_DOCS ||
    join(home, '.local/share/wineprefixes/factoryio/drive_c/users', process.env.USER || 'setyanoegraha', 'Documents/Factory IO')

  return {
    openplcCliBin: process.env.OPENPLC_CLI_BIN || join(home, '.local/bin/openplc-cli'),
    openplcAppImagePath: process.env.OPENPLC_APPIMAGE_PATH || join(home, 'OpenPLC.Editor-4.4.0.AppImage'),
    openplcUserData: process.env.OPENPLC_USER_DATA || join(home, '.config/open-plc-editor'),
    openplcRuntimeHost: process.env.OPENPLC_RUNTIME_HOST || '127.0.0.1',
    openplcRuntimePort: Number(process.env.OPENPLC_RUNTIME_PORT || '8443'),
    openplcUser: process.env.OPENPLC_USER || '',
    openplcPassword: process.env.OPENPLC_PASSWORD || '',
    workspaceRoot: resolve(process.env.OPENPLC_WORKSPACE_ROOT || join(home, 'Projects')),
    factoryioBin: process.env.FACTORYIO_BIN || join(home, '.local/bin/factoryio'),
    factoryioDir,
    factoryioScenesDir: join(factoryioDir, 'Scenes'),
    factoryioUserDocsDir,
    factoryioMyScenesDir: join(factoryioUserDocsDir, 'My Scenes'),
    factoryioWebApiUrl: process.env.FACTORYIO_WEB_API_URL || 'http://127.0.0.1:7410',
  }
}

function realpathClosestExisting(targetPath: string): string {
  let cursor = resolve(targetPath)
  const suffix: string[] = []
  while (!existsSync(cursor)) {
    const parent = dirname(cursor)
    if (parent === cursor) break
    suffix.unshift(cursor.slice(parent.length + (parent.endsWith('/') ? 0 : 1)))
    cursor = parent
  }
  const realBase = existsSync(cursor) ? realpathSync(cursor) : cursor
  return suffix.length > 0 ? join(realBase, ...suffix) : realBase
}

/** Verify that `candidatePath` stays inside at least one permitted root directory. */
export function assertContainedPath(candidatePath: string, allowedRoots: string[]): string {
  const resolved = realpathClosestExisting(candidatePath)
  for (const root of allowedRoots) {
    const realRoot = realpathClosestExisting(root)
    const rel = relative(realRoot, resolved)
    if (rel === '' || (!rel.startsWith('..') && !isAbsolute(rel))) {
      return resolved
    }
  }
  throw new Error(`Path "${candidatePath}" is outside allowed workspace roots: ${allowedRoots.join(', ')}`)
}
