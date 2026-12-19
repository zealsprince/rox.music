// Bundles the client scripts into static/js: enhance.ts for every page,
// home.ts for the home page, radio.ts for the stream page's copy of the Radio
// figure, and milkdrop.ts, which home.js fetches only when
// the Milkdrop tab is about to open. Vite emits no client entry while csr is
// off, so this builds on its own: as prebuild, and with --watch beside vite
// during dev.

import path from 'node:path'
import process from 'node:process'
import * as esbuild from 'esbuild'

const ENTRIES = ['src/enhance.ts', 'src/home.ts', 'src/radio.ts']
const OUT_DIR = path.resolve('static/js')

const options: esbuild.BuildOptions = {
  entryPoints: ENTRIES.map(entry => path.resolve(entry)),
  outdir: OUT_DIR,
  bundle: true,
  minify: true,
  format: 'iife',
  target: ['es2020'],
  legalComments: 'none',
  logLevel: 'info',
}

// Butterchurn's MIT licence asks for its notice in every copy, and the bundle
// is one. Its webpack build carries Rick Waldron's Math extensions, MIT too.
const NOTICE = `/*! Butterchurn, Copyright (c) 2013-2018 Jordan Berg. Math extensions, Copyright (c) Rick Waldron.
Both under the MIT License: Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions: The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software. THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE. */`

const lazy: esbuild.BuildOptions = {
  ...options,
  entryPoints: [path.resolve('src/milkdrop.ts')],
  banner: { js: NOTICE },
}

async function main(): Promise<void> {
  if (process.argv.includes('--watch')) {
    for (const each of [options, lazy])
      await (await esbuild.context(each)).watch()
    console.log(`[enhance] watching ${ENTRIES.join(', ')}, src/milkdrop.ts`)
    return
  }

  for (const each of [options, lazy]) {
    const result = await esbuild.build({ ...each, metafile: true })
    for (const [file, output] of Object.entries(result.metafile?.outputs ?? {}))
      console.log(`[enhance] ${path.basename(file)} ${output.bytes} B minified`)
  }
}

main().catch((error: Error) => {
  console.error(error.message)
  process.exit(1)
})
