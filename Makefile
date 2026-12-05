# SPDX-License-Identifier: Apache-2.0 OR MIT
# Semantic Version: v0.0.4
.PHONY: all build audit test contrast validate compress prune clean help

# ssg is pinned in mise.toml; override with `make build SSG=/path/to/ssg`.
SSG ?= ssg

all: build

help:
	@echo "Available Makefile targets:"
	@echo "  make build      - Compile static site using Rust static-site-generator"
	@echo "  make audit      - Run WCAG 2.2 AAA (Pa11y) and Lighthouse audits"
	@echo "  make contrast   - Verify color tokens against WCAG 2.2 AAA math ratios"
	@echo "  make validate   - Validate Markdown frontmatter schema integrity"
	@echo "  make compress   - Pre-compress static output with Brotli, Zstd & Gzip"
	@echo "  make prune      - Deterministically delete merged local/remote branches"
	@echo "  make clean      - Remove build artifacts and temporary files"

build:
	@command -v $(SSG) >/dev/null 2>&1 || { echo "ssg required: mise install (ssg is pinned in mise.toml)"; exit 1; }
	@rm -rf public
	@$(SSG) build -f ssg.toml
	@# docs/ is rebuilt from scratch so no stale fingerprinted file is served.
	@rm -rf docs && mkdir docs && cp -R public/. docs/
	@/usr/bin/python3 scripts/post-build.py
	@# ssg's build caches and sidecars are not part of the site.
	@rm -rf docs/.meta docs/.ssg docs/.ssg-cache docs/.ssg-plugin-cache.json
	@# Cloudflare applies _headers, and ssg's CSP there allows only 'self'
	@# styles and scripts. The pages' own meta CSP (scripts/post-build.py)
	@# also allows inline styles, jsDelivr and Formspree; a browser enforces
	@# both policies, so the header would break the contact page (ssg plan
	@# F46/WP-N10). Ship without it until ssg emits one policy per page.
	@rm -f docs/_headers

audit: contrast validate
	@if pa11y-ci --version >/dev/null 2>&1; then \
		pa11y-ci --config .pa11yci; \
	fi
	@/usr/bin/python3 scripts/regression-test.py

contrast:
	@/usr/bin/python3 scripts/audit-contrast.py

validate:
	@/usr/bin/python3 scripts/validate-frontmatter.py

compress:
	@bash scripts/compress-assets.sh public

prune:
	@bash scripts/prune-branches.sh origin

clean:
	@rm -rf public dist .cache coverage *.log
	@echo "Workspace cleaned."
