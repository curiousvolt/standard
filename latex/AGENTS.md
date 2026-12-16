# Classic Academic LaTeX Standard — Agent Specification (`v3.0.0`)

This document is the canonical contract for any AI agent or human author generating LaTeX documents under `curiousvolt/standard/latex/`. Follow every rule strictly to maintain a cohesive, publication-grade academic visual identity.

---

## 1. Visual Philosophy

1. **Pure White Paper & High-Contrast Ink:** Body text is always black/near-black (`#000000` / `InkPrimary`) on pure white (`#FFFFFF`) paper, typeset in Latin Modern (`lmodern`) serif with crisp typographic hierarchy.
2. **Structure Through Typography, Not Boxes:** Distinguish sections, theorems, remarks, equations, and code using spacing, font weight, italicization, small caps, and thin horizontal rules (`0.4pt`–`0.8pt`).
3. **Color Is Reserved Exclusively for Diagrams & Graphs:** Prose, headings, callouts, tables, and code blocks remain monochrome. Diagrams, waveforms, circuits, FSMs, and data structures use the 5 semantic engineering tokens (`DiagBlue`, `DiagTeal`, `DiagAmber`, `DiagCrimson`, `DiagSlate`).

---

## 2. Hard Prohibitions (Never Generate These)

- **NO vertical left-border callout bars** (e.g., `tcolorbox` left stripes, `mdframed` left rules, or thick colored sidebars). Use `amsthm` environments (`remark`, `definition`, `example`) or `bookhighlight` (thin top/bottom horizontal rules) instead.
- **NO shaded background cards or colored page fills** (no parchment/beige pages, no tinted callout boxes, no gray-shaded code blocks).
- **NO vertical rules in tables** (`|c|l|`). Always use `booktabs` (`\toprule`, `\midrule`, `\bottomrule`).
- **NO horizontally stretched circuit schematics.** Keep `CircuiTikZ` diagrams compact (`scale=0.95`, aspect ratio roughly `2:1` to `2.4:1`).
- **NO raw file paths or `\input{...}` strings in rendered headers/footers** (especially on Beamer slides or cheat sheets). Use clean section titles or document titles instead.
- **NO ad-hoc hex colors in `.tex` files.** Only use the 5 semantic tokens defined in `primary-theme.sty` / `primary-diagrams.sty`.
- **NO manual `Figure~\ref{...}` typing** when `cleveref` is loaded—prefer `\cref{fig:...}` / `\Cref{fig:...}`.

---

## 3. Archetype Decision Tree (Choose One Template First)

| User Request / Document Type | Clone This Template | Document Class & Theme Option |
| :--- | :--- | :--- |
| Technical essay, RFC, memo, light block diagram | `examples/01-minimal-blocks.tex` | `article` + `\usepackage{primary-theme}` |
| Database internals, storage engines, systems notes | `examples/02-database-systems.tex` | `article` + `\usepackage{primary-theme}` |
| Algorithms, graphs, complexity, pseudocode | `examples/03-algorithms-graphs.tex` | `article` + `\usepackage{primary-theme}` |
| Circuits, waveforms, Bode plots, SPI/timing, RTL | `examples/04-electrical-signals.tex` | `article` + `\usepackage{primary-theme}` |
| Long-form textbook, workbook, TOC + Index | `examples/05-book-workbook.tex` | `book` + `\usepackage[book]{primary-theme}` |
| Formal IEEE/ACM-style two-column technical paper | `examples/06-two-column-paper.tex` | `article` (`twocolumn`) + `\usepackage{primary-theme}` |
| Dense 3-column landscape exam/lab cheat sheet | `examples/07-cheatsheet.tex` | `article` (`landscape`) + `\usepackage[compact]{primary-theme}` |
| Clean pure-white 16:9 technical presentation | `examples/08-slides-beamer.tex` | `beamer` + `\usepackage[beamer]{primary-theme}` |
| Single-page ATS engineering resume | `examples/09-resume.tex` | Standalone `article` (Jake Gutierrez base) |

---

## 4. Semantic Color Token API (Diagrams & Graphs Only)

| Token | Hex | Primary Semantic Role |
| :--- | :--- | :--- |
| `DiagBlue` | `#1D4ED8` | Primary signal path, active nodes, main traces, primary FSM states |
| `DiagTeal` | `#0F766E` | Secondary/settled curves, valid data windows, storage/memory blocks |
| `DiagAmber` | `#B45309` | Highlights, voltage probes, trigger strobes, pivot/key emphasis |
| `DiagCrimson` | `#B91C1C` | Clocks, overshoot/critical markers, current arrows, error/write paths |
| `DiagSlate` | `#475569` | Structural metadata, neutral containers, secondary grid/reference |

Light node fills may use `DiagBlue!8`, `DiagTeal!8`, `DiagAmber!10`, `DiagCrimson!8`, or `DiagSlate!8` **only inside TikZ/PGFPlots diagrams**.

---

## 5. Utility Macro Reference

### `primary-theme.sty`
- **Theorems & Callouts (`amsthm`):** `theorem`, `lemma`, `corollary`, `proposition`, `definition`, `example`, `remark`
- **Editorial Highlight (Top/Bottom Rules Only):** `\begin{bookhighlight}[Optional Title] ... \end{bookhighlight}`
- **Inline Utilities:** `\pcode{text}` (monospace inline code), `\pkey{Ctrl+C}` (minimal outlined keycap), `\prule` (full-width `0.4pt` hairline), `\pdouble` (classic double rule)
- **Workbook & Cheat Sheet Helpers:** `\workbooklines{n}` (`n` subtle dotted response lines), `\cheatsec{Section Title}` (small-caps header framed by top/bottom hairlines)
- **Code & Algorithms:** `lstlisting` (top/bottom horizontal rules, monochrome + muted comments; supports `C`, `Python`, `SQL`, `Verilog`, `SystemVerilog`, `Rust`) and `algorithm` + `algpseudocode` (`ruled` style)
- **Units & Cross-Refs:** `siunitx` (`\SI`, `\si`, plus `\byte`, `\kibi`, `\mebi`, `\gibi`) and `cleveref` (`\cref`, `\Cref`)

### `primary-diagrams.sty`
- **Blocks & Architecture:** `pblock`, `pblock blue`, `pblock teal`, `pblock amber`, `pblock crimson`, `pblock slate`, `pcontainer`, `parrow`, `pbiarrow`, `pdasharrow`
- **CS Data Structures:** `bnode` (multipart B+Tree node), `gvertex`, `gvertex active`, `gvertex done`, `arrbox`, `arrbox active`, `arrbox done`
- **Register Bitfields:** `\regfield{x_start}{x_end}{msb}{lsb}{label}{color}`
- **Circuits & Plots:** `circuitikz` (`vprobe`, `iprobe`), `primaryplot` (linear PGFPlots), `primarybode` (log-x Bode PGFPlots), `\plotcallout{x}{y}{anchor}{text}`
- **Digital Timing:** `primarytiming`, `\timinggrid`, `\timingrow`, `\timingclk`, `\timingbit`, `\timingbus`, `\timingcursor`, `\timingsetuphold`
- **FSM & Sequences:** `pstate`, `pstate accept`, `pstate active`, `seqactor`, `seqactor blue/teal/amber/crimson`, `\seqmsg`, `\seqret`

---

## 6. Build Verification Checklist

Before finishing any document:
1. Run `latexmk -pdf <file>.tex` (works from `latex/` or `latex/examples/` via `.latexmkrc`).
2. Confirm zero undefined control sequences, zero overfull `\hbox` > `10pt`, and zero missing citations (`?`).
3. Verify all diagrams remain centered, compact, and legible in both color and grayscale print.
