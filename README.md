<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./assets/wordmark-dark.svg" />
    <source media="(prefers-color-scheme: light)" srcset="./assets/wordmark-light.svg" />
    <img alt="Vellum" src="./assets/wordmark-light.svg" width="360" />
  </picture>

  <p>
    <strong>An editorial, local-first publishing engine for technical documentation and essays.</strong>
  </p>

  <p>
    <a href="https://vellum.dev"><img src="https://img.shields.io/badge/website-live-d4a024?style=flat&labelColor=2b2623" alt="Website" /></a>
    <a href="https://vellum.dev/docs"><img src="https://img.shields.io/badge/docs-read-4e7fa3?style=flat&labelColor=2b2623" alt="Documentation" /></a>
    <a href="https://demo.vellum.dev"><img src="https://img.shields.io/badge/demo-try_it-5a8f69?style=flat&labelColor=2b2623" alt="Live Demo" /></a>
    <a href="https://github.com/curiousvolt/standard/discussions"><img src="https://img.shields.io/badge/discussions-join-cf5c55?style=flat&labelColor=2b2623" alt="Discussions" /></a>
  </p>
</div>

<br />

<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./assets/preview-dark.svg" />
    <source media="(prefers-color-scheme: light)" srcset="./assets/preview-light.svg" />
    <img alt="Vellum editorial split preview" src="./assets/preview-light.svg" width="100%" />
  </picture>
</div>

<br />

<!-- CORE SECTION -->
## Overview

Vellum turns plain Markdown repositories into fast, typographically refined web publications. It compiles content, diagrams, and backlinks at build time with zero client-side bloat.

* **Instant builds** — Incremental compiler processes 1,000+ pages in under 300ms.
* **Native math & graphs** — First-class LaTeX rendering and bidirectional link graphs out of the box.
* **Theme-aware assets** — Automatic light and dark palettes with zero layout shift.
* **Edge-ready output** — Emits static HTML and assets deployable to any CDN or worker runtime.

**Built with:** TypeScript · Unified / Remark · KaTeX · Mermaid · Cloudflare Workers

<table width="100%">
  <thead>
    <tr>
      <th width="896" align="left">
        <picture>
          <source media="(prefers-color-scheme: dark)" srcset="./assets/icon-tip-dark.svg" />
          <source media="(prefers-color-scheme: light)" srcset="./assets/icon-tip-light.svg" />
          <img alt="" src="./assets/icon-tip-light.svg" width="14" align="absmiddle" />
        </picture>
        &nbsp;Tip
      </th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>
        Run <code>npx create-vellum@latest --theme primary</code> to scaffold a pre-configured publication with dark/light assets and math rendering enabled.
      </td>
    </tr>
  </tbody>
</table>

---

<!-- LATEX STANDARD -->
## LaTeX Standard (`latex/`)

This repository also includes the **Classic Academic LaTeX Standard** ([`latex/`](./latex)) — a modular design system (`primary-theme.sty`, `primary-diagrams.sty`), reusable TikZ/CircuiTikZ/PGFPlots snippets, 9 ready-to-compile templates, and [`AGENTS.md`](./latex/AGENTS.md) for AI-assisted document generation.

**Copy-paste prompt for AI agents:**

```text
Follow `curiousvolt/standard/latex/AGENTS.md` strictly. Pick the matching template from `latex/examples/`, compose exclusively with `primary-theme.sty` and `primary-diagrams.sty`, and obey all visual guardrails.
```

---

<!-- CONDITIONAL SECTION: Include for multi-component projects -->
## Architecture

```mermaid
%%{init: {
  'look': 'classic',
  'theme': 'base',
  'themeVariables': {
    'fontFamily': 'Georgia, Times New Roman, serif',
    'primaryColor': '#2b2623',
    'primaryTextColor': '#f7f2e7',
    'primaryBorderColor': '#d4a024',
    'lineColor': '#9e8f82',
    'secondaryColor': '#1f1b18',
    'tertiaryColor': '#14110f'
  }
}}%%
flowchart LR
    A@{ shape: docs, label: "Markdown & YAML" } --> B{{AST Parser}}
    B --> C[(Link Graph & Index)]
    C --> D[[Static Renderer]]
    D --> E@{ shape: cloud, label: "Edge Output" }

    classDef gold fill:#2b2623,stroke:#d4a024,stroke-width:1.5px,color:#f7f2e7
    classDef blue fill:#2b2623,stroke:#4e7fa3,stroke-width:1.5px,color:#f7f2e7
    classDef sage fill:#2b2623,stroke:#5a8f69,stroke-width:1.5px,color:#f7f2e7
    classDef red fill:#2b2623,stroke:#cf5c55,stroke-width:1.5px,color:#f7f2e7

    class A,E gold
    class B blue
    class C sage
    class D red
```

---

<!-- CORE SECTION -->
## Quick Start

<table width="100%">
  <thead>
    <tr>
      <th width="896" align="left">Prerequisites</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>
        <strong>Node.js 20+</strong> &nbsp;·&nbsp; <strong>npm 10+</strong>
      </td>
    </tr>
  </tbody>
</table>

```bash
# Create a new publication
npx create-vellum@latest my-site
cd my-site

# Start the local preview server
npm run dev
```

<table width="100%">
  <tbody>
    <tr>
      <td width="896">
        <details>
          <summary><strong>Configuration &amp; Environment Options</strong></summary>
          <br />
          <table width="100%">
            <thead>
              <tr>
                <th width="200" align="left">Option</th>
                <th width="160" align="left">Default</th>
                <th width="510" align="left">Description</th>
              </tr>
            </thead>
            <tbody>
              <tr>
                <td><code>contentDir</code></td>
                <td><code>./content</code></td>
                <td>Source directory for Markdown files</td>
              </tr>
              <tr>
                <td><code>outDir</code></td>
                <td><code>./dist</code></td>
                <td>Compiled static output directory</td>
              </tr>
              <tr>
                <td><code>typography</code></td>
                <td><code>serif</code></td>
                <td>Base reading preset (<code>serif</code>, <code>sans</code>, <code>mono</code>)</td>
              </tr>
              <tr>
                <td><code>math</code></td>
                <td><code>true</code></td>
                <td>Enable build-time KaTeX math rendering</td>
              </tr>
            </tbody>
          </table>
        </details>
      </td>
    </tr>
  </tbody>
</table>

<table width="100%">
  <tbody>
    <tr>
      <td width="896">
        <details>
          <summary><strong>Local Development &amp; Testing</strong></summary>
          <br />
          <pre lang="bash"><code>git clone https://github.com/curiousvolt/standard.git
cd standard
cp .env.example .env
npm install
npm run dev      # Start local dev server
npm test         # Run unit and integration tests
npm run build    # Build production bundle</code></pre>
        </details>
      </td>
    </tr>
  </tbody>
</table>

<table width="100%">
  <tbody>
    <tr>
      <td width="896">
        <details>
          <summary><strong>Project Structure</strong></summary>
          <br />
          <pre><code>.
├── assets/          # Theme-aware wordmark, tip icons, and preview SVGs
├── packages/
│   ├── core/        # Incremental Markdown compiler and AST pipeline
│   ├── cli/         # Dev server, file watcher, and bundler
│   ├── graph/       # Backlink indexer and graph visualizer
│   └── themes/      # Editorial light/dark stylesheets
├── tests/           # Unit and snapshot test suites
├── LICENSE          # MIT license
├── README.md        # Repository standard documentation
└── SECURITY.md      # Vulnerability reporting policy</code></pre>
        </details>
      </td>
    </tr>
  </tbody>
</table>

---

<!-- CONDITIONAL SECTION: Include for multi-package repos -->
## Ecosystem

<table width="100%">
  <thead>
    <tr>
      <th width="220" align="left">Package</th>
      <th width="546" align="left">Description</th>
      <th width="130" align="center">Status</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><a href="./packages/core"><code>@vellum/core</code></a></td>
      <td>Incremental Markdown compiler and AST pipeline</td>
      <td align="center"><img src="https://img.shields.io/badge/stable-5a8f69?style=flat" alt="Stable" /></td>
    </tr>
    <tr>
      <td><a href="./packages/cli"><code>@vellum/cli</code></a></td>
      <td>Local dev server, watcher, and production bundler</td>
      <td align="center"><img src="https://img.shields.io/badge/stable-5a8f69?style=flat" alt="Stable" /></td>
    </tr>
    <tr>
      <td><a href="./packages/graph"><code>@vellum/graph</code></a></td>
      <td>Backlink indexer and interactive canvas widget</td>
      <td align="center"><img src="https://img.shields.io/badge/beta-d4a024?style=flat" alt="Beta" /></td>
    </tr>
    <tr>
      <td><a href="./packages/themes"><code>@vellum/themes</code></a></td>
      <td>Editorial light/dark presets and print stylesheets</td>
      <td align="center"><img src="https://img.shields.io/badge/stable-5a8f69?style=flat" alt="Stable" /></td>
    </tr>
  </tbody>
</table>

---

<!-- CONDITIONAL SECTION: Include for active feature tracking -->
## Roadmap

- [x] Incremental AST compiler with live reload
- [x] Build-time KaTeX math and Mermaid rendering
- [x] Theme-aware `<picture>` asset pipeline
- [ ] Full-text fuzzy search index
- [ ] PDF and print-ready book export

---

<!-- CORE SECTION -->
## Contributing & Community

* **Bug reports & feature requests:** Open an issue in [GitHub Issues](https://github.com/curiousvolt/standard/issues).
* **Architecture & design proposals:** Start a thread in [GitHub Discussions](https://github.com/curiousvolt/standard/discussions).
* **Security vulnerabilities:** Please review [`SECURITY.md`](./SECURITY.md) before disclosing.
* **Pull requests:** See [`CONTRIBUTING.md`](./CONTRIBUTING.md) for local setup and commit conventions.

---

<!-- CORE SECTION -->
<div align="center">
  <p>
    Released under the <a href="./LICENSE">MIT License</a>.
  </p>

  <p>
    <a href="https://github.com/curiousvolt/standard/releases"><img src="https://img.shields.io/badge/version-v1.4.0-4e7fa3?style=flat&labelColor=2b2623" alt="Version" /></a>
    <a href="https://github.com/curiousvolt/standard/actions"><img src="https://img.shields.io/badge/build-passing-5a8f69?style=flat&labelColor=2b2623" alt="Build Status" /></a>
    <a href="./LICENSE"><img src="https://img.shields.io/badge/license-MIT-d4a024?style=flat&labelColor=2b2623" alt="MIT License" /></a>
    <a href="https://bundlephobia.com"><img src="https://img.shields.io/badge/gzip-14kb-cf5c55?style=flat&labelColor=2b2623" alt="Bundle Size" /></a>
  </p>
</div>