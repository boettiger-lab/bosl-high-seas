# High Seas Explorer

[![DOI](https://zenodo.org/badge/1194160096.svg)](https://doi.org/10.5281/zenodo.20674176)

Configuration for the **High Seas Explorer**, a marine conservation decision-support map app with a natural-language data agent. **Live:** <https://high-seas.nrp-nautilus.io>. The [EBSA explorer](https://high-seas.nrp-nautilus.io/explorer/) ([`explorer/`](explorer/)) ranks the high seas part of every EBSA on provisional pillars, with no LLM.

The map, chat, and agent code live in the [GLEN](https://github.com/SchmidtDSE/glen) library (loaded from CDN); this repo only carries the configuration — `index.html`, `layers-input.json`, `system-prompt.md`, and `k8s/`. See [AGENTS.md](AGENTS.md) to configure or deploy.

To cite, use the DOI above. BSD 2-Clause.
