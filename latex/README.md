# Classic Academic LaTeX Standard (`v3.0.0`)

A modular, utility-first LaTeX design system and component library modeled after native academic `article`/`book` typography—pure white paper, Latin Modern serif hierarchy, restrained multi-color vector diagrams, and zero bloated boxes.

> **Using an AI coding or writing agent?** Point it directly at [`AGENTS.md`](./AGENTS.md) so every generated PDF follows the exact macros, tokens, and visual guardrails.

---

## Repository Structure

```text
latex/
├── AGENTS.md                       # Canonical rules, prohibitions & macro API for AI agents
├── README.md                       # Usage guide and archetype index
├── .latexmkrc                      # Path-independent build config (outputs clean PDF, isolates build/)
├── primary-theme.sty               # Typography, amsthm, booktabs, listings, algorithms, siunitx, cleveref
├── primary-diagrams.sty            # CircuiTikZ, PGFPlots, digital timing, CS structures, FSM & sequence macros
├── references.bib                  # Shared BibTeX reference database
├── snippets/                       # Reusable diagram fragments (\input{snippets/...})
│   ├── blocks.tex                  # Two-tier rectangular block architecture
│   ├── cs-structures.tex           # B+Tree leaf split & heap/graph building blocks
│   ├── circuits.tex                # Compact RC anti-aliasing filter (+ Op-Amp & CMOS templates)
│   ├── waveforms.tex               # Underdamped vs. critically damped step response (+ Bode template)
│   ├── systems.tex                 # Mixed-signal pipeline & 32-bit ADC_CTRL register bitfield
│   ├── fsm.tex                     # RTL SPI/DMA controller finite state machine
│   └── sequence.tex                # Host CPU / DMA / ADC protocol sequence diagram
└── examples/                       # 9 ready-to-compile document archetypes
    ├── 01-minimal-blocks.tex       # Minimal technical essay with rectangular diagrams
    ├── 02-database-systems.tex     # CS systems: LSM-Trees, WAL, Bloom filters & B+Trees
    ├── 03-algorithms-graphs.tex    # Algorithms: weighted graphs, Dijkstra pseudocode & min-heaps
    ├── 04-electrical-signals.tex   # ECE: circuits, step response, Bode plot, SPI timing & C firmware
    ├── 05-book-workbook.tex        # Long-form book/workbook with TOC, chapters, exercises & Index
    ├── 06-two-column-paper.tex     # Two-column IEEE/ACM-style paper with spanning figures & BibTeX
    ├── 07-cheatsheet.tex           # 3-column landscape reference sheet with aligned formula tables
    ├── 08-slides-beamer.tex        # Pure-white 16:9 Beamer slides reusing snippets/ directly
    └── 09-resume.tex               # Single-page ATS-parsable engineering resume
```

---

## Quick Start

From inside `latex/` (or directly inside `latex/examples/`):

```bash
# Compile any example to a clean PDF (aux files isolated in build/)
latexmk -pdf examples/04-electrical-signals.tex

# Compile the full Book/Workbook (automatically runs makeindex)
latexmk -pdf examples/05-book-workbook.tex

# Compile the Two-Column Paper (automatically runs bibtex)
latexmk -pdf examples/06-two-column-paper.tex

# Clean temporary build artifacts
latexmk -C
```

### Package Options (`primary-theme.sty`)

| Option | Purpose |
| :--- | :--- |
| *(default)* | Standard single- or two-column `article` (`1in` margins, section-free numbering) |
| `[book]` | Chapter-scoped theorem/equation numbering and running chapter/section headers |
| `[compact]` | Tight `0.4in` margins and compact spacing for 3-column landscape cheat sheets |
| `[beamer]` | Minimal pure-white Beamer slide styling + semantic diagram color tokens |
