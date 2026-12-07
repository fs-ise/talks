# Repository notes

- This directory is a Quarto reveal.js talk project. Its project config is `_quarto.yml`; `presentation.qmd` and `paper.md` use this directory's `references.bib` and the shared `../../assets/apa.csl`.
- Shared styles and brand images are stored directly in the repository-level `assets/` directory; the presentation extension bundles them into `_site/assets/` when rendering. Keep talk-specific figures in this directory's `figures/`.
- From this directory, use `make preview` (or `quarto preview presentation.qmd`) for live editing and `make render` (or `quarto render`) to build. Rendered output goes to ignored `_site/`; there is no configured lint or test suite.
- Quarto extensions are vendored in `_extensions/` (FS-ISE presentation, QR code, and Iconify). `make install` adds them; `make update-extension` updates all installed extensions. Run these only when dependency changes are intended.
- `make update-template` runs `copier update --trust`. Copier protects `presentation.qmd`; project scaffolding and `.copier-answers.yml` are template-managed, so inspect update diffs before accepting them.
- The final slide's QR image is `_extensions/fs-ise/qrcode/assets/example-com.svg` and currently encodes `https://example.com`; update the SVG if changing the destination. Presenter details and visible slide content are edited in `presentation.qmd`.
- The parent BEALS repository is separate from this talk project's Quarto commands.

### SVG Animation in Reveal.js Slides

Animate SVG diagrams using **sequential SVG snapshots and Reveal.js fragments**, rather than JavaScript animations.

- Create numbered SVG files (`diagram_0.svg`, `diagram_1.svg`, etc.), each representing one animation state.
- Overlay SVGs in a `position: relative` container, with each image using `position: absolute` and identical dimensions.
- Use Reveal.js fragment classes (`fragment`, `fade-out`, `current-visible`) and synchronized `data-fragment-index` values to transition between states.
- Keep SVG dimensions, alignment, and layout consistent to avoid visual jumps.
- Prefer this approach for progressively revealing diagram elements, relationships, or conceptual changes.

**Reference:** [Session 9 – Spohrer et al. example](https://github.com/fs-ise/machine-learning-for-big-data/blob/main/slides/session_09.qmd).
