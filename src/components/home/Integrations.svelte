<script lang="ts">
  import Rich from '$components/Rich.svelte'
  import { i18n } from '$lib/i18n/context'
  import { ArrowUpRight } from '@lucide/svelte'
  import RadioFigure from './RadioFigure.svelte'

  const { t, href } = i18n()

  const TABS = [
    { id: 'plugins', label: t('home-int-plugins') },
    { id: 'radio', label: t('home-int-radio') },
    { id: 'subsonic', label: t('home-int-subsonic') },
    { id: 'mcp', label: t('home-int-mcp') },
    { id: 'ipc', label: t('home-int-ipc') },
  ]

  interface Line {
    // A missing number is a fold: the lines between its neighbours are left
    // out, and the numbers on either side jump the way the file does.
    n?: number
    text: string
    mark?: string
  }

  // examples/plugins/internet-archive/plugin.json in rox, as written, with
  // only the lines around the marked ones kept.
  const MANIFEST: Line[] = [
    { n: 1, text: '{' },
    { n: 2, text: '  "id": "internet-archive",' },
    { text: '' },
    { n: 6, text: '  "entry": {' },
    { n: 7, text: '    "script": { "path": "archive.py", "interpreter": "python3" }', mark: 'A' },
    { n: 8, text: '  },' },
    { text: '' },
    { n: 15, text: '  "capabilities": {' },
    { n: 16, text: '    "sandbox": { "network": ["archive.org", "*.us.archive.org", "*.ca.archive.org"] },', mark: 'B' },
    { n: 17, text: '    "source": {' },
    { text: '' },
    { n: 21, text: '      "radio": true,', mark: 'C' },
    { n: 22, text: '      "links": true,', mark: 'D' },
    { n: 23, text: '      "actions": [' },
    { text: '' },
    { n: 26, text: '          "label": "Download Original",', mark: 'E' },
    { text: '' },
    { n: 33, text: '}' },
  ]

  const MANIFEST_NOTES = [
    { mark: 'A', text: t('home-int-plugins-note.entry') },
    { mark: 'B', text: t('home-int-plugins-note.network') },
    { mark: 'C', text: t('home-int-plugins-note.radio') },
    { mark: 'D', text: t('home-int-plugins-note.links') },
    { mark: 'E', text: t('home-int-plugins-note.action') },
  ]

  const DIALOG_NOTES = [
    { mark: 'A', text: t('home-int-dialog-note.where') },
    { mark: 'B', text: t('home-int-dialog-note.rest') },
    { mark: 'C', text: t('home-int-dialog-note.vault') },
  ]

  // What Settings > MCP hands out for a bare install, with rox in /Applications.
  const MCP_CONFIG: Line[] = [
    { n: 1, text: '{' },
    { n: 2, text: '  "mcpServers": {' },
    { n: 3, text: '    "rox": {' },
    { n: 4, text: '      "command": "/Applications/rox.app/Contents/MacOS/rox-mcp"' },
    { n: 5, text: '    }' },
    { n: 6, text: '  }' },
    { n: 7, text: '}' },
  ]

  // base_tools() in rox-mcp, in its order. The last four answer only while
  // Let MCP Clients Use Plugins is on.
  const PLAYER_TOOLS = [
    'now_playing',
    'transport',
    'ab_repeat',
    'search_library',
    'get_queue',
    'add_to_queue',
    'track_info',
    'listening_history',
    'rescan_library',
    'get_tasks',
    'start_task',
    'stop_task',
  ]
  const PLUGIN_TOOLS = ['plugins', 'plugin_browse', 'plugin_search', 'plugin_action']

  // Each command and the reply rox ctl's own printers write for it, against
  // the Tones example with its collection synced into the library. add has
  // no printer of its own, so it shows the reply's JSON with or without
  // --json. watch prints the status, then one per event.playback, here a
  // pause from the window.
  const SESSION = [
    { cmd: 'rox ctl search A4', method: 'library.search', out: ['rox - Tones - A4, 440 Hz  [0:10]  plugin:tones|tone:A4'] },
    { cmd: 'rox ctl --json add --next "plugin:tones|tone:A4"', method: 'queue.add', out: ['{', '  "queued": 1', '}'] },
    { cmd: 'rox ctl next', method: 'transport.next', out: ['playing  rox - A4, 440 Hz', '        0:00 / 0:10  volume 1.00'] },
    { cmd: 'rox ctl ab 2 6', method: 'transport.ab', out: ['playing  rox - A4, 440 Hz', '        0:03 / 0:10  volume 1.00', '        A-B 0:02 to 0:06'] },
    { cmd: 'rox ctl watch', method: 'subscribe', out: ['playing  rox - A4, 440 Hz', '        0:04 / 0:10  volume 1.00', '        A-B 0:02 to 0:06', 'paused  rox - A4, 440 Hz', '        0:05 / 0:10  volume 1.00', '        A-B 0:02 to 0:06'] },
  ]

  const RADIO_NOTES = [
    t('home-int-radio-note.buffer'),
    t('home-int-radio-note.marks'),
    t('home-int-radio-note.capture'),
  ]

  const IPC_NOTES = [
    t('home-int-ipc-note.gate'),
    t('home-int-ipc-note.check'),
    t('home-int-ipc-note.socket'),
  ]

  type Kind = 'key' | 'str' | 'lit' | 'punct' | 'plain'

  // Enough of a JSON lexer to colour a line: keys, strings, literals and
  // brackets. Anything else passes through as plain text.
  const TOKEN = /("(?:[^"\\]|\\.)*")(\s*:)?|\b(true|false|null|\d+)\b|([{}[\]])/g

  function pieces(line: string): { kind: Kind, text: string }[] {
    const out: { kind: Kind, text: string }[] = []
    let last = 0

    for (const match of line.matchAll(TOKEN)) {
      const at = match.index ?? 0
      if (at > last)
        out.push({ kind: 'plain', text: line.slice(last, at) })

      if (match[1] && match[2]) {
        out.push({ kind: 'key', text: match[1] })
        out.push({ kind: 'plain', text: match[2] })
      }
      else if (match[1]) {
        out.push({ kind: 'str', text: match[1] })
      }
      else if (match[3]) {
        out.push({ kind: 'lit', text: match[3] })
      }
      else {
        out.push({ kind: 'punct', text: match[0] })
      }

      last = at + match[0].length
    }

    if (last < line.length)
      out.push({ kind: 'plain', text: line.slice(last) })

    return out
  }
</script>

{#snippet json(lines: Line[])}
  <ol class="code">
    {#each lines as line, i (i)}
      <li class:marked={line.mark} class:fold={!line.n}>
        <span class="ln" aria-hidden="true">{line.n ?? '⋮'}</span>
        <code style:--lead={line.text.search(/\S|$/)}>{#each pieces(line.text) as piece, i (i)}<span class={piece.kind}>{piece.text}</span>{/each}</code>
        <span class="mk">{line.mark ?? ''}</span>
      </li>
    {/each}
  </ol>
{/snippet}

{#snippet legend(notes: { mark: string, text: string }[])}
  <ol class="legend">
    {#each notes as note (note.mark)}
      <li><span class="mk">{note.mark}</span>{note.text}</li>
    {/each}
  </ol>
{/snippet}

<!-- Notes that don't point at one spot in their figure, so they carry no letter. -->
{#snippet plain(notes: string[])}
  <ul class="legend plain">
    {#each notes as note (note)}
      <li>{note}</li>
    {/each}
  </ul>
{/snippet}

{#snippet more(key: string, path: string)}
  <a class="onward plain" href={href(path)}>
    {t(key)}
    <ArrowUpRight size={17} aria-hidden="true" />
  </a>
{/snippet}

<!--
  Five panels, each a real artefact from rox beside a short story. Without the
  script the tab row is hidden and the five run one under another.
-->
<section id="integrations" aria-label={t('home-int')}>
  <span class="vertical" aria-hidden="true">{t('home-int')}</span>

  <div class="tab-row" role="tablist" aria-label={t('home-int.tabs')} data-tabs>
    {#each TABS as tab, i (tab.id)}
      <button
        type="button"
        role="tab"
        id="int-{tab.id}"
        aria-selected={i === 0}
        aria-controls="int-panel-{tab.id}"
        tabindex={i === 0 ? 0 : -1}
      >{tab.label}</button>
    {/each}
  </div>

  <div class="tab-stack">
    <div class="slide tab-pane current" id="int-panel-plugins" role="tabpanel" aria-labelledby="int-plugins">
      <div class="story">
        <h2>{t('home-int-plugins.title')}</h2>
        <p>{t('home-int-plugins.body')}</p>
        <p>{t('home-int-plugins.trust')}</p>
        {@render more('home-int-plugins.more', '/plugins')}
      </div>

      <figure class="art">
        <figcaption class="file">
          <span>internet-archive/plugin.json</span>
          <span>{t('home-int-plugins.file')}</span>
        </figcaption>
        <div class="sheet">{@render json(MANIFEST)}</div>
        <p class="foot"><span>.roxp</span>{t('home-int-plugins-note.pack')}</p>
      </figure>

      <div class="notes">{@render legend(MANIFEST_NOTES)}</div>
    </div>

    <div class="slide tab-pane" id="int-panel-radio" role="tabpanel" aria-labelledby="int-radio">
      <div class="story">
        <h2>{t('home-int-radio.title')}</h2>
        <p>{t('home-int-radio.body')}</p>
        <p>{t('home-int-radio.capture')}</p>
        {@render more('home-int-radio.more', '/stream')}
      </div>

      <div class="art">
        <RadioFigure />
      </div>

      <div class="notes">{@render plain(RADIO_NOTES)}</div>
    </div>

    <div class="slide tab-pane" id="int-panel-subsonic" role="tabpanel" aria-labelledby="int-subsonic">
      <div class="story">
        <h2>{t('home-int-subsonic.title')}</h2>
        <p>{t('home-int-subsonic.body')}</p>
        {@render more('home-int-subsonic.more', '/stream')}
      </div>

      <figure class="art">
        <div class="dialog">
          <div class="head">
            <strong>{t('home-int-dialog')}</strong>
            <span class="mk">A</span>
            <small>{t('home-int-dialog.note')}</small>
          </div>
          <div class="field">
            <span>{t('home-int-dialog.name')}</span>
            <span class="box">{t('home-int-dialog.name-hint')}</span>
          </div>
          <div class="field">
            <span>{t('home-int-dialog.server')}</span>
            <span class="box">https://music.example.com</span>
            <span class="mk">B</span>
          </div>
          <div class="field">
            <span>{t('home-int-dialog.login')}</span>
            <span class="pair">
              <span class="box">{t('home-int-dialog.user')}</span>
              <span class="box">{t('home-int-dialog.password')}</span>
            </span>
            <span class="mk">C</span>
          </div>
          <div class="field">
            <span></span>
            <span class="button">{t('home-int-dialog.connect')}</span>
          </div>
          <div class="buttons">
            <span class="button">{t('home-int-dialog.cancel')}</span>
            <span class="button primary">{t('home-int-dialog.add')}</span>
          </div>
        </div>
      </figure>

      <div class="notes">{@render legend(DIALOG_NOTES)}</div>
    </div>

    <div class="slide tab-pane" id="int-panel-mcp" role="tabpanel" aria-labelledby="int-mcp">
      <div class="story">
        <h2>{t('home-int-mcp.title')}</h2>
        <p><Rich key="home-int-mcp.body" /></p>
        {@render more('home-int-mcp.more', '/control')}
      </div>

      <figure class="art">
        <figcaption class="file">
          <span>{t('home-int-mcp.config')}</span>
          <span>JSON</span>
        </figcaption>
        <div class="sheet">{@render json(MCP_CONFIG)}</div>
        <p class="foot">{t('home-int-mcp.path')}</p>
      </figure>

      <div class="notes">
        <div class="file">
          <span>{t('home-int-mcp.tools')}</span>
          <span>{PLAYER_TOOLS.length + PLUGIN_TOOLS.length}</span>
        </div>
        <ul class="tools">
          {#each PLAYER_TOOLS as tool (tool)}
            <li>{tool}</li>
          {/each}
          {#each PLUGIN_TOOLS as tool (tool)}
            <li class="gated">{tool}</li>
          {/each}
        </ul>
        <p class="foot">{t('home-int-mcp.plugins')}</p>
      </div>
    </div>

    <div class="slide tab-pane" id="int-panel-ipc" role="tabpanel" aria-labelledby="int-ipc">
      <div class="story">
        <h2>{t('home-int-ipc.title')}</h2>
        <p><Rich key="home-int-ipc.body" /></p>
        {@render more('home-int-ipc.more', '/control')}
      </div>

      <figure class="art">
        <figcaption class="file">
          <span>{t('home-int-ipc.file')}</span>
          <span>{t('home-int-ipc.method')}</span>
        </figcaption>
        <div class="sheet term">
          {#each [SESSION.slice(0, 3), SESSION.slice(3)] as half, h (h)}
            <div class="half">
              {#each half as step (step.cmd)}
                <div class="step">
                  <div class="cmd">
                    <code><span class="prompt" aria-hidden="true">$</span>{step.cmd}</code>
                    <span class="method">{step.method}</span>
                  </div>
                  {#each step.out as line, i (i)}
                    <code class="out">{line}</code>
                  {/each}
                </div>
              {/each}
            </div>
          {/each}
        </div>
      </figure>

      <div class="notes">{@render plain(IPC_NOTES)}</div>
    </div>
  </div>
</section>

<style>
  section {
    position: relative;
    overflow: hidden;
    padding: calc(clamp(62px, 6vw, 142px) + var(--blend, 0px)) var(--edge) calc(clamp(68px, 7vw, 162px) + var(--blend, 0px)) max(12vw, var(--edge));
    background: var(--bg-root);
    color: var(--text-bright);
  }

  .vertical {
    position: absolute;
    top: 50%;
    left: 1vw;
    color: var(--accent);
    translate: 0 -50%;
  }

  /* ── Panels ── */

  /* The story and the figure sit centred on each other. What explains the
     figure (its lettered notes, MCP's tools) runs as a band under both, so a
     tall figure doesn't leave the story stranded at the top of its column. */
  .slide {
    display: grid;
    grid-template-areas: 'story art' 'notes notes';
    grid-template-columns: minmax(0, 40fr) minmax(0, 58fr);
    align-items: center;
    align-content: start;
    gap: clamp(30px, 2.8vw, 60px) 6%;
  }

  .story {
    grid-area: story;
  }

  /* Not `.key`: the code sheets already colour their JSON keys with that. */
  .notes {
    grid-area: notes;
    min-width: 0;
    padding-top: clamp(18px, 1.5vw, 30px);
    border-top: 1px solid var(--border);
    font: 450 clamp(11px, 0.78vw, 15px) / 1.65 var(--font-mono);
  }

  /* MCP's band opens on its own heading rule. */
  .notes:has(> .file) {
    padding-top: 0;
    border-top: 0;
  }

  h2 {
    color: inherit;
    font: 720 min(2.9vw, 58px) / 1.03 var(--font-display);
    font-variation-settings: 'wdth' 82;
    letter-spacing: -0.055em;
    margin-left: -0.04em;
  }

  .story p {
    max-width: 40ch;
    margin: 1.15em 0;
    color: var(--text);
    font-size: clamp(17px, 1.18vw, 22px);
  }

  .story p :global(code) {
    font-size: 0.86em;
  }

  .art {
    grid-area: art;
    min-width: 0;
    margin: 0;
    font: 450 clamp(11px, 0.78vw, 15px) / 1.65 var(--font-mono);
  }

  /* A file's name tab over a ruled sheet, like an editor's, without the grey
     box: the rules carry it. */
  .file {
    display: flex;
    justify-content: space-between;
    align-items: baseline;
    gap: 1.5em;
    padding: 0.55em 0;
    border-bottom: 2px solid var(--accent-text);
    color: var(--accent-text);
    font-size: 0.92em;
    letter-spacing: 0.02em;
  }

  .file span:last-child {
    color: var(--text-muted);
    text-align: right;
  }

  .sheet {
    border-bottom: 1px solid var(--border);
    background: repeating-linear-gradient(transparent 0 calc(1.65em - 1px), color-mix(in srgb, var(--border) 45%, transparent) calc(1.65em - 1px) 1.65em);
  }

  .code {
    padding: 0.6em 0;
    list-style: none;
  }

  .code li {
    display: grid;
    grid-template-columns: 3.2ch minmax(0, 1fr) 2ch;
    gap: 1.4ch;
  }

  .code li.fold code {
    align-self: center;
    height: 0;
    border-top: 1px dashed var(--border-light);
  }

  .code li.marked {
    background: color-mix(in srgb, var(--accent) 10%, transparent);
  }

  .ln {
    color: var(--text-faint);
    text-align: right;
  }

  code {
    padding: 0;
    border: 0;
    background: none;
    color: var(--text-bright);
    font: inherit;
    white-space: pre-wrap;
    overflow-wrap: anywhere;
  }

  /* A wrapped line hangs two columns inside its own indent. */
  .code code {
    padding-left: calc((var(--lead, 0) + 2) * 1ch);
    text-indent: calc((var(--lead, 0) + 2) * -1ch);
  }

  .key {
    color: var(--text-bright);
  }

  .str {
    color: var(--accent-text);
  }

  .lit {
    color: var(--text-bright);
    font-weight: 700;
  }

  .punct {
    color: var(--text-muted);
  }

  .mk {
    display: inline-grid;
    place-items: center;
    align-self: start;
    width: 1.75em;
    height: 1.65em;
    background: var(--accent);
    color: var(--text-on-accent);
    font: 700 0.85em / 1 var(--font-mono);
  }

  .code .mk:empty {
    visibility: hidden;
  }

  .legend {
    display: grid;
    padding: 0;
    grid-template-columns: repeat(auto-fit, minmax(min(100%, 24ch), 1fr));
    gap: 0.5em 2.5em;
    list-style: none;
    color: var(--text);
  }

  .legend li {
    display: flex;
    gap: 1em;
  }

  .legend .mk {
    flex: none;
  }

  .plain li {
    display: block;
    padding-left: 1em;
    border-left: 2px solid var(--accent-text);
  }

  .foot {
    display: flex;
    flex-wrap: wrap;
    gap: 0.2em 1.2em;
    margin-top: 1em;
    color: var(--text-muted);
    font-size: 0.92em;
  }

  .foot span {
    color: var(--accent-text);
  }

  /* ── Subsonic ── */

  .dialog {
    display: grid;
    gap: 1.45em;
    padding: clamp(18px, 2vw, 34px);
    border: 1px solid var(--border-light);
    background: var(--bg-panel);
    font-family: var(--font-sans);
    font-size: clamp(13px, 0.92vw, 17px);
    clip-path: polygon(0 0, calc(100% - 22px) 0, 100% 22px, 100% 100%, 0 100%);
  }

  .head {
    display: grid;
    grid-template-columns: 1fr auto;
    gap: 0.3em 1em;
    margin-bottom: 0.4em;
  }

  .head strong {
    font-size: 1.15em;
  }

  .head small {
    grid-column: 1 / -1;
    color: var(--text-muted);
    font-size: 0.85em;
  }

  .field {
    display: grid;
    grid-template-columns: minmax(5em, 9em) minmax(0, 1fr) 1.75em;
    align-items: center;
    gap: 1em;
  }

  .box,
  .button {
    min-width: 0;
    padding: 0.5em 0.8em;
    border: 1px solid var(--border);
    background: var(--bg-input);
    color: var(--text-faint);
    overflow: hidden;
    text-overflow: ellipsis;
    white-space: nowrap;
  }

  .pair {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 0.6em;
  }

  .button {
    justify-self: start;
    padding-inline: 1.1em;
    background: var(--bg-control);
    color: var(--text-bright);
  }

  .buttons {
    display: flex;
    justify-content: flex-end;
    gap: 0.6em;
    margin-top: 0.4em;
    padding-top: 1.1em;
    border-top: 1px solid var(--border);
  }

  .button.primary {
    border-color: var(--accent);
    background: var(--accent);
    color: var(--text-on-accent);
  }

  /* ── MCP ── */

  .tools {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(21ch, 1fr));
    column-gap: 1.5ch;
    padding: 0;
    list-style: none;
  }

  .tools li {
    display: flex;
    align-items: center;
    padding: 0.6em 0;
    border-bottom: 1px solid var(--border);
    color: var(--text-bright);
  }

  .tools li::before {
    content: '';
    flex: none;
    width: 0.5em;
    height: 0.5em;
    margin-right: 0.8em;
    background: var(--accent);
  }

  .tools .gated::before {
    background: none;
    outline: 1px solid var(--accent-text);
  }

  /* Four by four on a desktop, so the four plugin tools make the last row and
     the note under it reads as theirs. */
  @media (min-width: 951px) {
    .tools {
      grid-template-columns: repeat(4, minmax(0, 1fr));
    }
  }

  /* ── IPC ── */

  .term {
    padding-bottom: 0.6em;
    background: none;
  }

  .step {
    display: grid;
  }

  .cmd {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    gap: 0 1.5em;
    margin-top: 0.7em;
    padding-top: 0.7em;
    border-top: 1px solid var(--border);
  }

  .half:first-child .step:first-child .cmd {
    margin-top: 0;
    border-top: 0;
  }

  /* On a wide screen one column of the session would stand well over the
     other panes, so it's set in two there. Measured, not a fit limit. */
  @media (min-width: 1800px) {
    .term {
      display: grid;
      grid-template-columns: repeat(2, minmax(0, 1fr));
      gap: 2.5em;
    }

    .step:first-child .cmd {
      margin-top: 0;
      border-top: 0;
    }
  }

  .prompt {
    margin-right: 1ch;
    color: var(--accent-text);
  }

  .method {
    color: var(--accent-text);
    white-space: nowrap;
  }

  .term code {
    line-height: 1.85;
  }

  .out {
    color: var(--text);
  }

  @media (max-width: 850px) {
    section {
      padding: calc(50px + var(--blend, 0px)) var(--edge);
    }

    /* The tab row names the section here. */
    .vertical {
      display: none;
    }

    .file {
      flex-wrap: wrap;
      gap: 0.2em 1.5em;
    }

    .file span:last-child {
      text-align: left;
    }

    h2 {
      font-size: min(9vw, 60px);
    }

    .tab-row {
      justify-content: space-between;
      gap: 0;
      margin-bottom: 30px;
    }

    .tab-row button {
      font-size: clamp(13px, 3.6vw, 20px);
    }

    .slide {
      grid-template-areas: 'story' 'art' 'notes';
      grid-template-columns: 100%;
      align-content: start;
      gap: 34px;
    }

    .story {
      padding-top: 0;
    }

    .art {
      font-size: 11px;
    }

    .cmd {
      flex-wrap: wrap;
      gap: 0 1.5em;
    }
  }

  @media (max-width: 480px) {
    .field {
      grid-template-columns: minmax(0, 1fr) 1.75em;
    }

    .field > span:first-child {
      grid-column: 1 / -1;
      color: var(--text-muted);
      font-size: 0.85em;
    }

    .field > span:first-child:empty {
      display: none;
    }
  }
</style>
