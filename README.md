# rox.music

![rox.music](assets/readme/splash.png)

The marketing and download site for [rox](https://github.com/zealsprince/rox). SvelteKit
prerendered to static HTML, served from GitHub Pages.

## Getting started

Node.js, version in `.node-version`.

```bash
npm install
npm run dev
npm run build
npm run preview
```

`npm run lint`, `npm run typecheck` and `npm run locales` all run in CI and must pass.

## Project structure

```text
scripts/         # Node tooling, run through tsx
src/
  components/    # Svelte components
  data/          # Page structure and config as typed modules
  lib/i18n/      # Locale registry, message lookup, inline markup
  lib/server/    # Build-time only, runs during prerender
  locales/       # One Fluent catalog per language
  params/        # Route param matchers
  routes/        # SvelteKit routes, all under [[lang]]
  types/         # Shared types
  enhance.ts     # Client script for every page, bundled to static/js/enhance.js
  home.ts        # Client script for the home page, bundled to static/js/home.js
  milkdrop.ts    # The Milkdrop figure, bundled to static/js/milkdrop.js and fetched on demand
  radio.ts       # Client script for the stream page, bundled to static/js/radio.js
  enhance/       # Modules of enhance.ts
  home/          # Modules of home.ts
  milkdrop/      # Modules of milkdrop.ts
  looks.scss     # What each workspace restyles beyond its colours
  tokens.scss    # Colour per workspace and theme, type and spacing scales
static/          # Copied to the site root verbatim
```

Copy lives in `src/locales`. `src/data` holds the shape around it: which cells a
grid has, which sections a page has, which message key fills each one.

## Languages

The site ships in the same languages rox itself does, with the same source
locale and the same Fluent catalogs: `src/locales/<id>/rox.ftl` here,
`crates/rox-i18n/locales/<id>/rox.ftl` there. A string that exists in both
should carry the same key.

English lives at the site root and the rest sit behind a locale prefix, so
`/download` and `/de/download` are the same page. Every route is under
`[[lang=locale]]`, and the prerender crawler finds the translations through the
language picker in the header, which is the only reason `/de` gets built at all.
Slugs stay English.

Adding a language is one row in `LOCALES` (`src/lib/i18n/registry.ts`) and one
ftl file mirroring en-CA. Everything else follows: the picker, the hreflang
tags, the sitemap and the prerender all read the registry.

```bash
npm run locales                       # parity gate, also runs in CI
ROX_PSEUDOLOCALE=1 npm run dev        # brackets and pads every resolved string
```

The parity check fails when a locale's key inventory drifts from en-CA in either
direction, and warns about keys nothing in `src` names. The pseudo-locale is how
you find the literal that dodged extraction: it's the only text on the page
without brackets, and it shows you which layouts can't absorb German-length
copy before German does.

Messages can carry `[links](/paths)`, `[aliases](@repo)`, `` `code` ``,
`**bold**` and `_italic_`. `renderRich` in `src/lib/i18n` turns those into HTML
and the `<Rich>` component renders them. Aliases resolve through the table at
the bottom of that file, which is where a URL linked more than once belongs,
along with any `rel` it needs.
Anything targeting an element inside rich text needs `:global()`, since Svelte's
scoping class never lands on markup it didn't compile.

## Release data

The download page fetches the newest releases from the GitHub API during prerender and
bakes it into the HTML. `src/lib/server/release.ts` falls back to a local cache, then to
the committed snapshot `src/data/release.fallback.json`, with a warning when it does.
A new rox release triggers a rebuild here through a `repository_dispatch` of type
`rox-release`, fired by rox's release workflow.

Regenerate the fallback snapshot when rox's asset naming changes. It's the listing the
loader reads, cut down to the newest stable release and any candidates published after
it, with only the fields the loader uses:

```bash
gh api 'repos/zealsprince/rox/releases?per_page=10' \
  | jq '[.[] | select(.draft | not)]
        | .[:(map(.prerelease) | index(false)) + 1]
        | map({tag_name, html_url, published_at, draft, prerelease,
               assets: [.assets[] | {name, browser_download_url, size}]})' \
  > src/data/release.fallback.json
```

## Download counts

The download page carries an all-time tally in the top right and a `Stats` disclosure
under the platform cards. Each platform is a full-width strip, one segment per release
with the oldest on the left, shaded against that platform's own best release; a segment's
`title` carries the version, the date and the number. Built at prerender.

`src/lib/server/downloads.ts` reads the counts off the GitHub releases API, with the same
cache-then-fallback layering as the release loader. Nothing has to be stored for this: a
release is already a point in time and its `download_count` is its own.

A `Week` / `Release` button group switches between two views of the same counts. The
control appears at four complete weeks, and week becomes the view the page opens on at
twenty-six.

The weekly view is the one that needs storage, because `download_count` is a running total
GitHub keeps no history for and a month not recorded can't be recovered later.
`.github/workflows/snapshot.yml` writes one row a day into the tracked
`src/data/downloads.history.json` and commits it. A week is worth the difference between
its last snapshot and the previous week's, so the view appears once four complete weeks
exist. Weeks run Monday to Sunday, the one in progress is left out because a partial week
always draws short, and a gap in the snapshots lands on the week that ends it rather than
going missing.

The snapshot workflow runs an hour before the deploy cron rather than triggering a deploy,
because commits made with the default `GITHUB_TOKEN` don't fire other workflows.

```bash
npm run snapshot                      # appends today's row, idempotent
ROX_MOCK_HISTORY=1 npm run dev        # invents 30 weeks, so the weekly view leads
ROX_MOCK_HISTORY=10 npm run dev       # 10 weeks, offered but not leading
```

The weekly strip is the one thing here that can't be checked by building it, since it
needs months of samples that only exist after months. `src/lib/server/mock-history.ts`
generates a deterministic set so the layout can be looked at now. It's gated on `dev` as
well as on the variable, so a build with `ROX_MOCK_HISTORY` set in the environment still
reads the real file and there is no path from it to a published page.

Counts cover the GitHub release assets and nothing else. `rox-player-bin` on the AUR
installs the Linux tarball, so its installs are already in there. The source-built AUR
packages report votes and a popularity score rather than installs, and the flake reports
nothing, so adding either to the total would mean inventing a number.

## Screenshots

Source images live in the rox repo. `npm run images` re-encodes them into the AVIF and
WebP set under `static/screenshots` and writes `src/data/screenshots.generated.json`,
which `Screenshot.svelte` uses to build its `srcset`. Output is committed, so a normal
build needs neither sharp nor a rox checkout. A finished run deletes any
`<name>-<width>.avif` or `.webp` in those folders that the manifest no longer lists.

```bash
npm run images                        # expects ../rox
ROX_REPO=/path/to/rox npm run images
```

The workspace previews are `kind: 'capture'`, read from the 2x captures under
`~/.cache/rox-trailer/captures/site-2x` (`ROX_CAPTURES` moves it). Images with no home in
the rox repo, like screenshots of other people's software, are `kind: 'content'`: their
originals live in `assets/content`, outside the deployed `static`, and their encodes are
written to `static/content`.

## Icons

UI icons come from `@lucide/svelte`. Brand marks live in `src/components/icons` as plain
components: Apple, Tux and GitHub carry paths from simple-icons (CC0-1.0), and Windows is
drawn here because simple-icons dropped it.

Icons render to inline SVG at prerender.

## Social cards and app icons

`npm run assets` draws the app icons from the rox mark, and the Open Graph cards from the
mark, a headline out of the en-CA catalog and a capture of the player. Output is
committed and it doesn't run during a build.

## License

[MIT](LICENSE)
