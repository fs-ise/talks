# FS-ISE Talks

This repository publishes Quarto presentation slides for FS-ISE talks with GitHub Pages.

The home page automatically lists talks using each presentation's title,
subtitle, and authors from its `presentation.qmd` front matter.

## Add a talk

1. Add the talk to the [handbook bibliography](https://github.com/fs-ise/handbook/blob/main/data/talks.bib) first.
2. From the repository root, create the presentation in a top-level talk directory using the [FS-ISE Quarto presentation Copier template](https://github.com/fs-ise/quarto-template-presentation):

   ```bash
   pipx inject copier copier-template-extensions
   copier copy --trust gh:fs-ise/quarto-template-presentation talks/YYYY_CONFNAME_TALKALIAS
   ```

   Use the directory name `talks/YYYY_CONFNAME_TALKALIAS` and add the actual talk slides to its `presentation.qmd`. Commit the generated presentation project and its required extensions.
3. After the slides are published, add a `slides_url` field to that talk's entry in `talks.bib`, pointing to `https://fs-ise.github.io/talks/talks/YYYY_CONFNAME_TALKALIAS/`. The handbook uses this field to link the slides from its [talks overview](https://fs-ise.github.io/handbook/research/talks/2026_12_14_advancing_literature_review_automation_through_api_based_searches_design_of_an_independent_emulator.html).

The Pages workflow renders each `talks/<name>/presentation.qmd` and publishes its output at the matching path.

## Preview

To preview an individual presentation, run this from the repository root:

```bash
quarto preview talks/2026_ICIS2026_QuEALS/presentation.qmd
```
