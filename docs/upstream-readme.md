# Notes from the upstream project (rebranded)

PilotFrame is part of DeskPilot Studio. It is a modified version of FigCraft by the ArtCraft team
(https://github.com/storytold/figcraft), used under the MIT OR Apache-2.0 licence. The ArtCraft name and
logos have been removed; nothing here is made, sponsored or endorsed by the ArtCraft Team.

<p align="center">
  <a href="https://github.com/storytold">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/vijaysamved-svg/pilotvector/main/docs/brand/deskpilot-logo-white.png">
      <img alt="DeskPilot" src="https://raw.githubusercontent.com/vijaysamved-svg/pilotvector/main/docs/brand/deskpilot-logo.png" width="200">
    </picture>
  </a>
</p>

<p align="center">
  <img src="assets/app-icon/hicolor/256x256/apps/com.deskpilot.pilotframe.png" width="128" height="128" alt="PilotFrame icon: an engraved chameleon on a mint-green tile">
</p>

<h1 align="center">PilotFrame</h1>

<p align="center">
  <b>Interface design and prototyping: open source, collaborative and built in pure Rust.</b><br>
  Frames, auto layout, components and variants, vector networks, styles, variables and prototypes,<br>
  in a native app that opens instantly and works offline. Open source, and yours.
</p>

<p align="center">
  <br>
  <a href="https://sonarcloud.io/project/overview?id=storytold_pilotframe"></a>
  <a href="https://coderabbit.ai"></a>
</p>

<p align="center">
  <a href="https://github.com/storytold"></a>
</p>

<p align="center">
  <a href="https://github.com/storytold/figcraft"><b>PilotFrame on github.com/storytold</b></a> ·
  <a href="https://github.com/storytold">DeskPilot</a> ·
  <a href="https://github.com/storytold">All DeskPilot apps</a>
</p>

<br>

<p align="center">
  <br><sub><b>Ridgeline</b>: auto layout screens built from components, with Light and Dark modes from one set of colour variables · <code>examples/ridgeline-app.pilotframe</code></sub>
</p>

<br>

> [!NOTE]
> **DeskPilot is a community of artists from all walks of life.** Designers, illustrators, developers,
> musicians, game makers &mdash; if you make things, you're one of us. **[Come say hi on Discord](https://github.com/storytold).**

<p align="center">
  <a href="#a-look-around">A look around</a> ·
  <a href="#made-in-pilotframe">Made in PilotFrame</a> ·
  <a href="#features">Features</a> ·
  <a href="#built-for-agents">Agents</a> ·
  <a href="#under-the-hood">Under the hood</a> ·
  <a href="#get-started">Get started</a> ·
  <a href="#the-crafting-apps">DeskPilot apps</a> ·
  <a href="https://github.com/storytold">Discord</a>
</p>

<br>

<table>
  <tr>
    <td width="25%" valign="top">
      <h3>🎛️ Familiar by design</h3>
      The toolbar, layers panel, Design panel, menus and shortcuts sit right where your hands expect them.
    </td>
    <td width="25%" valign="top">
      <h3>⚡ Native and fast</h3>
      A Rust engine with a persistent document model: edits touch only what changed, so creating a node in a 20,000-node file takes a fraction of a millisecond. No Electron, no web view.
    </td>
    <td width="25%" valign="top">
      <h3>🔌 Offline and private</h3>
      Your files are plain <code>.pilotframe</code> archives on your own disk. No account, no telemetry, and nothing leaves your computer unless you share a file (<a href="#privacy-and-online-sharing">what sharing sends where</a>). SVG, PNG, JPG, WebP and PDF in and out; <code>.fig</code> files open (best effort), and so do designs exported as the public REST API file JSON, with their prototypes and variables.
    </td>
    <td width="25%" valign="top">
      <h3>🤖 Agent-ready</h3>
      Every menu item, tool and drag is a command, so the same engine runs from the UI, the CLI, a JSON control channel or an MCP server.
    </td>
  </tr>
</table>

<br>

## A look around

<table>
<tr>
<td width="50%" valign="top">
  <p align="center"><sub><b>Components and variants</b>: component sets, variant properties and the Assets panel · <code>examples/ridgeline-design-system.pilotframe</code></sub></p>
</td>
<td width="50%" valign="top">
  <p align="center"><sub><b>Prototyping</b>: connections, transitions, back actions and a flow · <code>examples/ridgeline-onboarding.pilotframe</code></sub></p>
</td>
</tr>
<tr>
<td width="50%" valign="top">
  <p align="center"><sub><b>Developer Mode</b>: ready-for-dev status, annotations and React code where component properties become props · <code>examples/ridgeline-app.pilotframe</code></sub></p>
</td>
<td width="50%" valign="top">
  <p align="center"><sub><b>Vector networks</b>: points and handles, variable-width strokes, booleans that stay editable · <code>examples/glass-and-vectors.pilotframe</code></sub></p>
</td>
</tr>
<tr>
<td width="50%" valign="top">
  <p align="center"><sub><b>Layout grids and styles, light theme</b>: a 12-column grid, paint, text, effect and grid styles, charts drawn from shapes · <code>examples/ridgeline-studio-dashboard.pilotframe</code></sub></p>
</td>
<td width="50%" valign="top">
  <p align="center"><sub><b>Live sessions</b>: three apps on one <code>pilotframe-server</code> file, with cursors, selections, cursor chat and spotlight</sub></p>
</td>
</tr>
<tr>
<td width="50%" valign="top">
  <p align="center"><sub><b>Boards</b>: a whiteboard file kind with sticky notes, templates, connectors, a shared timer and voting, in the same live sessions</sub></p>
</td>
<td width="50%" valign="top">
  <p align="center"><sub><b>Developer Mode measurements</b>: redlines placed between layers or along a side, saved in the file and following the layers · <code>examples/ridgeline-app.pilotframe</code></sub></p>
</td>
</tr>
</table>

## Made in PilotFrame

Every design below was built entirely through PilotFrame's command API, the same one the MCP server
exposes to agents, and exported at 2x by PilotFrame's own renderer. The source files are in
[`examples/`](examples).

<table>
<tr>
<td width="33%" valign="top">
  <p align="center"><sub><b>Home, light</b></sub></p>
</td>
<td width="33%" valign="top">
  <p align="center"><sub><b>Trail detail</b></sub></p>
</td>
<td width="33%" valign="top">
  <p align="center"><sub><b>Home, dark</b>: the same frame in the Dark mode</sub></p>
</td>
</tr>
<tr>
<td colspan="3" valign="top">
  <p align="center"><sub><b>Ridgeline Studio</b>: a desktop dashboard on a 12-column grid, every chart made of shapes and vectors</sub></p>
</td>
</tr>
<tr>
<td colspan="2" valign="top">
  <p align="center"><sub><b>Glass weather</b>: glass and background blur, layer-blurred colour fields, a boolean cloud</sub></p>
</td>
<td width="33%" valign="top">
  <p align="center"><sub><b>Vector marks</b>: union, subtract and exclude, an angular gradient, a variable-width stroke</sub></p>
</td>
</tr>
<tr>
<td colspan="3" valign="top">
  <p align="center"><sub><b>Ridgeline UI</b>: colour ramps where every swatch is a paint style, exported through a slice</sub></p>
</td>
</tr>
</table>

## Features

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>Layouts that build themselves</h3>
      Auto layout in both directions, with wrap and grid (fixed, hug and `fr` tracks, cells that span), padding, gaps, alignment including text baselines, Hug / Fill / Fixed sizing, min and max sizes, absolute positioning, drag handles for padding and spacing right on the canvas, and arrow keys that move children through the flow, grid cells and nested frames. Constraints and layout grids for everything else.
    </td>
    <td width="50%" valign="top">
      <h3>Components that scale</h3>
      Main components, instances with overrides that survive edits, component sets with variants, properties, swap instance, detach, reset overrides and go to main component, and an Assets panel with live thumbnails, search and drag-to-canvas into frames and auto layout. Local styles and variables (colour, number, string, boolean) with modes, aliases and scopes, edited in a Variables table and bound to fills, strokes, effects, layout grids and instance properties. Fills, strokes, effects and layout grids reorder by dragging their rows.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>Vectors without compromise</h3>
      Real vector networks: the Pen and Pencil tools, vector edit mode with its own tools (pen that extends and branches paths, bend, paint bucket fills for any closed area, lasso, cut), point panel with handle mirroring and per-point corner radius, join, split and heal-on-delete, the shape builder (click or drag across the regions of overlapping shapes, strokes and open paths to merge them, Alt to remove them), boolean groups (union, subtract, intersect, exclude) whose operands stay editable on the canvas with the result following every drag, an operation per operand, flatten, outline stroke, arrowheads, dashes, per-side strokes and variable width strokes (width profile presets, and a Variable width tool that drags width points along the path, one side at a time with Alt). Rectangles with smooth (squircle) corners, polygons, stars, and arcs and rings shaped with on-canvas sweep, start and ratio handles or the Design panel's Arc fields.
    </td>
    <td width="50%" valign="top">
      <h3>Paints and effects</h3>
      Solid, linear, radial, angular and diamond gradients with on-canvas handles, image fills (fill, fit, crop, tile) with adjustments and presets, multiple fills and strokes, every blend mode, drop and inner shadows (spread offsets the outline exactly), layer and background blur (uniform or progressive), noise (mono, duo, multi), texture and glass (refraction, dispersion, frost, light), masks. Files are sRGB or Display P3, with exports tagged with the file's colour profile.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>Type that sets beautifully</h3>
      Text edited in place on the canvas (with inline IME composition), mixed styles within a paragraph, auto width and auto height, line height, letter and paragraph spacing, decoration, case, lists, OpenType features, variable font axes and text styles, right-to-left and mixed-direction text (Arabic, Hebrew) with the Unicode bidi algorithm, shaped with HarfRust and the open fonts from craft-fonts plus your system fonts.
    </td>
    <td width="50%" valign="top">
      <h3>Prototype and hand off</h3>
      Connections, triggers, actions and Smart Animate-style transitions, variables with conditionals (if / else if / else built in the interaction editor, expressions like <code>count + 1</code>), flows, a presentation view with device frames, hotspot hints and an Inspect panel, a live preview pane, and a click-through export as one HTML file that opens offline in any browser. Alt to measure distances and padding on the canvas, Inspect mode with measurements, annotations in colour-coded categories, a ready-for-dev list with a focus view and Compare changes (before / after with property-level diffs since a frame was marked ready), and code (CSS, HTML, React, Vue, Leptos, SwiftUI, Compose, ArkUI, Flutter, Uno C# Markup) where components take their properties as parameters, comment threads pinned to frames (replies, @mentions, reactions, read state) and named version history. Export any layer at any scale to PNG, JPG, WebP, SVG or PDF.
    </td>
  </tr>
</table>

<br>

## Built for agents

Every menu item, tool and gesture runs a command from one registry of 400+ commands. The UI, the CLI, the JSON control channel and the MCP server all call the same commands, so anything you can click, a script or an AI agent can do too.

```sh
# Headless: render and export
pilotframe-cli render landing.pilotframe -o landing.png --scale 2
pilotframe-cli export landing.pilotframe -o out/ --format svg

# Run a script of commands without a window
pilotframe-cli run build-card.json --out card.pilotframe

# Every command, with its parameters
pilotframe-cli commands --filter autoLayout

# Let an agent drive it over MCP (headless, or attached to the running app)
pilotframe-cli mcp
pilotframe-cli mcp --attach 47800
```

The desktop app also offers a loopback-only control channel (`pilotframe --control <port>`) for inspecting UI state, driving tools with pointer and key events, and taking screenshots. See [`docs/control-protocol.md`](docs/control-protocol.md), [`docs/mcp.md`](docs/mcp.md) and [`docs/cli.md`](docs/cli.md).

## Under the hood

- **Engine first:** a pure-data document model and a command engine, with a thin, swappable egui UI on top. Layering is checked at build time across the workspace crates (`cargo xtask layers`).
- **Persistent data:** the document lives in an immutable ordered map, so undo snapshots are cheap and layout, component sync and text measurement only revisit what changed.
- **Its own renderer:** tiny-skia on every core for the canvas and exports, with layer blending, effects and masks; booleans from linesweeper, geometry from kurbo, text from skrifa and HarfRust.
- **Runs in the browser:** the whole engine and UI compile to WebAssembly.
- **Accessible:** screen readers get names, roles, values and states for the tools, layer rows, fields, dropdowns, tabs and menus (AccessKit on desktop), F6 moves the keyboard between the toolbar, layers, canvas and properties (Tab within them, Escape back to the canvas), the system's reduce-motion setting is honoured, and panel text meets WCAG AA contrast in both themes.
- **Languages:** English, Russian and Turkish (reviewed by native speakers), and Spanish, French, German, Brazilian Portuguese, Japanese, Korean, Simplified Chinese, Czech, Indonesian, Georgian, Vietnamese and Bosnian drafts, picked in Preferences or taken from the system or browser and switched live; adding a language is one catalog file ([`docs/translating.md`](docs/translating.md)).
- **Plugins:** sandboxed WebAssembly plugins (a metered, pure-Rust interpreter with a memory cap and no file or network access, in the browser too) that act through the same commands, each run one undo step, within the permissions their manifest asks for. A Rust SDK and four example plugins are in [`plugins/`](plugins); see [`docs/plugins.md`](docs/plugins.md).
- **Live sessions (preview):** share the open file from the app (Share ▸ Start sharing: online through a server, or on your local network), give the others the short join code it shows (or the invite link), and edit it together: everyone's changes sync live, with cursors, selections, avatars and follow, and undo takes back only your own changes. Others join from the desktop app (invite links open it) or from the browser build. See [`docs/collab-protocol.md`](docs/collab-protocol.md).
- **A server of your own (preview):** `pilotframe-server` keeps a team's files, publishes them from the app (File ▸ Publish to server…, or Share ▸ Online with your server in Preferences) and hands out share links and join codes that let people edit or only view; files survive restarts and apps reconnect where they were. No accounts yet: links are the access. Releases ship it for Linux, and the desktop app joins over `wss://`; [hosting it on a rented Linux server](docs/server.md#deploy-on-a-linux-server) takes a systemd unit and Caddy or nginx (or Docker). See [`docs/server.md`](docs/server.md).
- **Never crashes:** no `unwrap`, `expect` or `panic` in shipped code, enforced by clippy; commands run behind a guard so a bug fails one action, not your session.
- **Clean-room:** implemented from public documentation and observed behaviour only. No proprietary code, file formats, icons or images.

## Get started

```sh
git clone https://github.com/storytold/figcraft
cd pilotframe
cargo run --release -p pilotframe            # the desktop app
cargo run --release -p pilotframe-server     # the collaboration server (docs/server.md)
cargo test --workspace                     # the test suite
cargo xtask ci                             # fmt, clippy, tests, layering and asset checks
```

Fonts for the UI and the Text tool come from [craft-fonts](https://github.com/storytold/craft-fonts), cloned next to this repository (`../craft-fonts`); without it PilotFrame falls back to your system fonts.

```sh
git clone https://github.com/storytold/craft-fonts ../craft-fonts
```

If you clone it after a first build, run `cargo clean -p pilotframe-text` once so the next build embeds the fonts.

**Start from a template.** The home screen's Templates tab has eight starter files (a mobile app, a landing page, a dashboard, a design system starter, a wireframe kit, social post sizes, presentation slides and an icon set starter), also under File ▸ New from template…. They are built in code from original, synthetic content, so scripts and agents can open them too: `file.newFromTemplate {template}` ([`docs/mcp.md`](docs/mcp.md#starter-templates)).

For the web build, install [trunk](https://trunkrs.dev/) and run `cargo xtask wasm`.

New contributors and AI agents: start with [`AGENTS.md`](AGENTS.md), then [`docs/`](docs/).

The [latest GitHub release](https://github.com/storytold/figcraft/releases/latest) includes macOS
(universal, signed and notarized), Windows (x64 and ARM64), Linux (AppImage, Debian, RPM, Flatpak, Arch
Linux, and tarball), FreeBSD (x86_64 and ARM64), and web builds. For 32-bit Windows,
[PilotFrame v0.16.0](https://github.com/storytold/figcraft/releases/tag/v0.16.0) was the last release
with both an x86 MSI and portable ZIP. Maintainers can find build, signing, and publication instructions
in [`docs/releasing.md`](docs/releasing.md).

> [!IMPORTANT]
> **Status:** PilotFrame is in **alpha**: about 49% of the way to replacing proprietary tools for real work, by our own estimate. Nearly all tracked interface design actions in the menu checklist are wired ([`docs/parity-checklist.md`](docs/parity-checklist.md)) and the core editor works end to end, but PilotFrame opens `.fig` files only best effort, has only a first preview of multiplayer (live sessions hosted from the app or a self-hosted server, with per-person undo and share links to edit or to view; no accounts, teams or cloud yet), runs its own WebAssembly plugins, and hasn't been checked against real design documents. The honest, area-by-area picture is in the [roadmap](ROADMAP.md) and [`docs/target-app-parity.md`](docs/target-app-parity.md). Expect rough edges and please file issues, or tell us what broke on [Discord](https://github.com/storytold).

## Privacy and online sharing

PilotFrame works offline: it has no account and no telemetry, and it contacts no server until you
share or join a file. Live sessions are a **preview**. Before you share anything that matters,
know what sharing does:

- **Share ▸ Online uploads the file to a server.** By default that is the public server at
  `collab.craftapps.dev`; you can set another one, or your own, in Preferences (and a build can
  ship without it: [`docs/releasing.md`](docs/releasing.md#the-default-server)). The file stays on
  the server after you stop sharing, until you remove it (Share ▸ Advanced ▸ Remove from server…)
  or nobody has opened it for 30 days, when a public server deletes it.
- **It is not end-to-end encrypted.** The connection to the server is encrypted (TLS), but the
  server stores the file unencrypted and whoever runs the server can read it. Don't share
  confidential work through a server you don't trust; run your own
  ([`docs/server.md`](docs/server.md)) or share on the local network instead.
- **The code or link is the access.** There are no accounts: anyone who has an edit code or link
  can open and change the file, anyone with a view code or link can open it. Stop sharing revokes
  them and disconnects everyone else.
- **Share ▸ Local network involves no server**, but it is not encrypted either: your app hosts
  the session and others connect to it directly, so use it on networks you trust.
- **No guarantees.** The public server is offered as is, without backups or uptime promises, and
  files on it can be removed. Keep your own saved copy of anything you share.

The default server's terms are in [`docs/online-sharing-terms.md`](docs/online-sharing-terms.md).

## The DeskPilot apps

PilotFrame is one of the **DeskPilot apps**: free, open-source creative tools from the
[DeskPilot](https://github.com/storytold) team, each written from scratch in Rust and each able to
stand on its own.

| | App | What it's for | Code | Learn more |
|:-:|---|---|---|---|
| <img src="https://raw.githubusercontent.com/vijaysamved-svg/pilotphoto/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotphoto.png" alt="" width="32" height="32"> | **PilotPhoto** | Image editing: layers, masks, type and real PSD files | [GitHub](https://github.com/storytold/photocraft) | [Website](https://github.com/storytold/photocraft) |
| <img src="https://raw.githubusercontent.com/vijaysamved-svg/pilotvector/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotvector.png" alt="" width="32" height="32"> | **PilotVector** | Vector illustration | [GitHub](https://github.com/storytold/vectorcraft) | [Website](https://github.com/storytold/vectorcraft) |
| <img src="https://raw.githubusercontent.com/vijaysamved-svg/pilotfilm/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotfilm.png" alt="" width="32" height="32"> | **PilotFilm** | Video editing, color and sound | [GitHub](https://github.com/storytold/filmcraft) | [Website](https://github.com/storytold/filmcraft) |
| <img src="https://raw.githubusercontent.com/vijaysamved-svg/pilotlight/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotlight.png" alt="" width="32" height="32"> | **PilotLight** | Photo library and raw development | [GitHub](https://github.com/storytold/lightcraft) | [Website](https://github.com/storytold/lightcraft) |
| <img src="https://raw.githubusercontent.com/vijaysamved-svg/pilotpdf/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotpdf.png" alt="" width="32" height="32"> | **PilotPDF** | Reading, organizing and protecting PDFs | [GitHub](https://github.com/storytold/pdfcraft) | [Website](https://github.com/storytold/pdfcraft) |
| <img src="https://raw.githubusercontent.com/vijaysamved-svg/pilotfx/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotfx.png" alt="" width="32" height="32"> | **PilotFX** | Motion graphics and visual effects | [GitHub](https://github.com/storytold/effectcraft) | [Website](https://github.com/storytold/effectcraft) |
| <img src="https://raw.githubusercontent.com/vijaysamved-svg/pilotdesign/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotdesign.png" alt="" width="32" height="32"> | **PilotDesign** | Page layout and publishing | [GitHub](https://github.com/storytold/designcraft) | [Website](https://github.com/storytold/designcraft) |
| <img src="https://raw.githubusercontent.com/vijaysamved-svg/pilotframe/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotframe.png" alt="" width="32" height="32"> | **PilotFrame** | Interface design and prototyping | [GitHub](https://github.com/storytold/figcraft) | [Website](https://github.com/storytold/figcraft) |
| <img src="https://raw.githubusercontent.com/vijaysamved-svg/pilotword/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotword.png" alt="" width="32" height="32"> | **PilotWord** | Word processing and documents | [GitHub](https://github.com/storytold/wordcraft) | [Website](https://github.com/storytold/wordcraft) |
| <img src="https://raw.githubusercontent.com/vijaysamved-svg/pilotsound/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotsound.png" alt="" width="32" height="32"> | **PilotSound** | Audio recording and editing | [GitHub](https://github.com/storytold/soundcraft) | [Website](https://github.com/storytold/soundcraft) |
| <img src="https://raw.githubusercontent.com/vijaysamved-svg/pilotdeck/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotdeck.png" alt="" width="32" height="32"> | **PilotDeck** | Presentations and slide decks | [GitHub](https://github.com/storytold/deckcraft) | [Website](https://github.com/storytold/deckcraft) |
| <img src="https://raw.githubusercontent.com/vijaysamved-svg/pilotcad/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotcad.png" alt="" width="32" height="32"> | **PilotCAD** | Computer-aided design | [GitHub](https://github.com/storytold/cadcraft) | [Website](https://github.com/storytold/cadcraft) |
| <img src="https://raw.githubusercontent.com/vijaysamved-svg/pilotgrid/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotgrid.png" alt="" width="32" height="32"> | **PilotGrid** | Spreadsheets and data | [GitHub](https://github.com/storytold/gridcraft) | [Website](https://github.com/storytold/gridcraft) |
| <img src="https://raw.githubusercontent.com/vijaysamved-svg/pilottexture/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilottexture.png" alt="" width="32" height="32"> | **PilotTexture** | 3D texture painting | [GitHub](https://github.com/storytold/texturecraft) | [Website](https://github.com/storytold/texturecraft) |
| <img src="https://raw.githubusercontent.com/vijaysamved-svg/pilotinspect/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotinspect.png" alt="" width="32" height="32"> | **PilotInspect** | See how any software works, then build your own | [GitHub](https://github.com/storytold/craft-anything) | [Website](https://github.com/storytold/craft-anything) |
| <img src="https://raw.githubusercontent.com/tangency-labs/pilotsolid/main/assets/icons/app/linux/exports/hicolor/64x64/apps/io.tangencylabs.pilotsolid.png" alt="" width="32" height="32"> | **PilotSolid** | Parametric 3D CAD by Tangency Labs (community app) | [GitHub](https://github.com/tangency-labs/pilotsolid) | |

And [**DeskPilot**](https://github.com/storytold) itself, our AI image and video studio for artists who want real control.

The DeskPilot apps share the same conventions: clean-room and pure Rust, native on macOS, Windows, Linux and FreeBSD, in the browser via WebAssembly, and fully drivable by agents.

<br>

<p align="center">
  <a href="https://github.com/storytold"></a>
</p>

<h3 align="center">Come make things with us</h3>

<p align="center">
  Our Discord is where people who make things hang out: designers sketching their first app,
  developers who just want a button to look right, illustrators, filmmakers, type nerds, and
  plenty of people still working out what they like to make. Share what you're building, ask for
  help, tell us what's broken or what you wish PilotFrame could do. You're welcome here.
</p>

<p align="center">
  <a href="https://github.com/storytold"><b>discord.gg/deskpilot</b></a> ·
  <a href="https://github.com/storytold">github.com/storytold</a> ·
  <a href="https://github.com/storytold">The DeskPilot apps</a> ·
  <a href="https://github.com/storytold/figcraft">PilotFrame</a>
</p>

---

## License and credits

PilotFrame is dual-licensed under [MIT](LICENSE-MIT) or [Apache-2.0](LICENSE-APACHE), at your option.
Copyright (c) 2026 ArtCraft Team and the FigCraft contributors. Required notices are in [NOTICE](NOTICE).

Every icon in PilotFrame is drawn in code or made for this project, and bundled fonts, images and other
assets keep their own open licenses; each one is listed with its author, source and license in
[ATTRIBUTION.md](ATTRIBUTION.md).

The DeskPilot name, wordmark and logos in [`docs/brand/`](docs/brand/) are trademarks of the
upstream authors and are not covered by this license. They may be used only unmodified, and only as
part of this repository and PilotFrame, under [`docs/brand/LICENSE-brand.txt`](docs/brand/LICENSE-brand.txt).
Forks and modified versions must remove them.

<p align="center">
  <a href="https://github.com/storytold"><img alt="DeskPilot" src="https://raw.githubusercontent.com/vijaysamved-svg/pilotvector/main/docs/brand/deskpilot-mark.png" width="28"></a><br>
  <sub>Made by the <a href="https://github.com/storytold">DeskPilot</a> team and community.</sub>
</p>

## Star history

[![Star History Chart](https://api.star-history.com/svg?repos=vijaysamved-svg/pilotframe&type=Date&legend=top-left)](https://www.star-history.com/?repos=storytold%2Fpilotframe&type=date&legend=top-left)
