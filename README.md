<!-- SPDX-License-Identifier: Apache-2.0 OR MIT -->

<p align="center">
  <img src="https://cloudcdn.pro/bankingonai/v1/logos/bankingonai.svg" alt="Banking on AI logo" width="128" />
</p>

<h1 align="center">Banking on AI</h1>

<p align="center">
  Research portal exploring transformative artificial intelligence applications, automated risk management, and algorithmic intelligence in modern banking.
</p>

<p align="center">
  <a href="https://github.com/sebastienrousseau/bankingonai.github.io/actions"><img src="https://img.shields.io/github/actions/workflow/status/sebastienrousseau/bankingonai.github.io/quality-gate.yml?style=for-the-badge&logo=github" alt="Build" /></a>
  <a href="https://github.com/sebastienrousseau/bankingonai.github.io/releases"><img src="https://img.shields.io/github/v/release/sebastienrousseau/bankingonai.github.io?style=for-the-badge&color=fc8d62&logo=git" alt="Release" /></a>
  <a href="https://static-site-generator.com/"><img src="https://img.shields.io/badge/SSG-0.0.77-66c2a5?style=for-the-badge&labelColor=555555&logo=rust" alt="Built with SSG" /></a>
  <a href="https://scorecard.dev/viewer/?uri=github.com/sebastienrousseau/bankingonai.github.io"><img src="https://img.shields.io/ossf-scorecard/github.com/sebastienrousseau/bankingonai.github.io?style=for-the-badge&label=OpenSSF%20Scorecard&logo=openssf" alt="OpenSSF Scorecard" /></a>
</p>

---

## Contents

**Getting started**

- [Overview](#overview) — architecture and design principles
- [Quick Start](#quick-start) — build and serve locally in minutes

**Ecosystem & Architecture**

- [Features](#features) — core capabilities and performance highlights
- [Technology Stack](#technology-stack) — SSG, Rust, and modern web standards
- [Accessibility & Compliance](#accessibility--compliance) — 100% WCAG 2.1 AAA and Lighthouse scores

**Operational**

- [Development](#development) — make targets, quality gates, and automated testing
- [Security](#security) — Subresource Integrity (SRI) and Content Security Policy (CSP)
- [License](#license) — dual Apache-2.0 and MIT licensing

---

## Overview

`bankingonai.github.io` is engineered for speed, privacy, and accessibility. Built with **Static Site Generator (SSG)** and the **Skeletonic Design System**, it delivers lightning-fast static page generation, zero third-party tracking cookies, and responsive Apple Human Interface Guidelines (HIG) navigation.

---

## Quick Start

### Prerequisites

Ensure you have `ssg` installed via Cargo:

```bash
mise install   # installs the ssg version pinned in mise.toml
```

### Local Build & Development

Clone the repository and compile the static assets:

```bash
git clone https://github.com/sebastienrousseau/bankingonai.github.io.git
cd bankingonai.github.io

# Build into a fresh docs/ with the pinned ssg
mise exec -- make build

# Serve docs/ as production does (Cloudflare Workers)
npx wrangler dev
```

---

## Deployment

The committed site in `docs/` is served from Cloudflare Workers static
assets (`wrangler.jsonc`, `.github/workflows/deploy-cloudflare.yml`):

- a pull request dry-runs the deploy, with no credentials;
- a push to a `feat/**` branch deploys a preview to workers.dev;
- a push to `main` deploys production at bankingonai.co.

`worker/notFound.js` answers unknown paths with the 404 page and a 404
status, and `_redirects` (copied into `docs/`) keeps removed pages on a
301. ssg's `_headers` is not published: its CSP allows only same-origin
styles and scripts, and a browser enforces it alongside each page's own
CSP, which would break the contact page. CI fails when the ssg pin is
not the latest release or did not build `docs/`
(`scripts/check-ssg-pin.py`), when canonical URLs, the sitemap, hreflang
or og:url are wrong (`scripts/check-seo.py`), and runs axe-core on every
page.

---

## Features

- **Static Site Generator (SSG) Compilation**: High-throughput Markdown and Tera template processing with pre-rendered HTML.
- **Apple HIG Responsive Navigation**: Sticky blur glass header with horizontal/vertical element alignment, squarcle buttons, and mobile hamburger drawer.
- **Subresource Integrity (SRI)**: SHA-384 cryptographic hashing on all external and internal stylesheets and scripts.
- **Content Security Policy (CSP)**: Hardened security headers restricting unvetted origins while permitting high-performance execution.
- **Full Client Search Engine**: Instant multi-term indexing and live modal search via `search-index.json`.
- **System Theme Auto-Detection**: Instant switching between Light, Dark, and System modes with zero visual flash.
- **100% WCAG AAA Compliance**: High contrast ratios, full keyboard navigation, ARIA landmarks, and semantic heading hierarchies.

---

## Technology Stack

| Component | Technology | Description |
|---|---|---|
| **Static Engine** | [Static Site Generator (SSG)](https://static-site-generator.com/) | High-speed Rust static site generator |
| **Design Framework** | [Skeletonic CSS](https://skeletonic.io) | Minimalist, zero-dependency layout engine |
| **Icons & Assets** | [CloudCDN](https://cloudcdn.pro) | Distributed edge CDN for SVG vector assets |
| **Runtime** | Vanilla ECMAScript | Zero runtime framework overhead |

---

## Development

Run automated regression tests and the 10-pillar quality audit:

```bash
# Run repository regression test
python3 scripts/regression-test.py

# Run portfolio master quality gate
make test
```

---

## Security

Every deployment adheres to strict security and integrity standards:

- **Content Security Policy**: Every page carries a meta CSP (written by
  `scripts/post-build.py`) that limits scripts, styles and forms to this site,
  jsDelivr and Formspree. It still allows inline scripts and styles.
- **Cryptographic Asset Integrity**: Guaranteed Subresource Integrity via SHA-384 digests.
- **Privacy by Default**: No user tracking, analytics cookies, or third-party fingerprinting.

---

## License

Copyright © 2024 - 2026 Sebastien Rousseau. All rights reserved.

Licensed under the Apache License, Version 2.0 or the MIT license at your option.
