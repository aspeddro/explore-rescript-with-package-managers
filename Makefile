# Makefile: helper targets for this repo

.PHONY: clean deps install-all install

# Clean up node_modules and lib directories recursively
clean:
	@echo "Searching for node_modules and lib directories..."
	@find . -type d \( -name "node_modules" -o -name "lib" \) -prune -print -exec rm -rf {} +
	@echo "Done."

# Install dependencies in each subfolder that contains a package.json.
# Behavior:
# - If a lockfile or packageManager field suggests pnpm, uses `pnpm install`.
# - If Bun is detected, uses `bun install`.
# - If yarn is detected, uses `yarn install`.
# - Otherwise defaults to `npm install`.
# The rule will skip directories without a package.json and will continue
# through errors, returning non-zero if any install failed.
.PHONY: deps install-all install
install-all: deps

deps:
	@echo "Installing dependencies for packages with package.json..."
	@rc=0; \
	for d in */; do \
	  [ -d "$$d" ] || continue; \
	  if [ -f "$$d/package.json" ]; then \
	    echo; echo "==> $${d%/}"; \
	    cd "$$d" || { echo "failed to cd into $$d"; rc=1; break; }; \
	    if [ -f "pnpm-lock.yaml" ]; then \
			if command -v pnpm >/dev/null 2>&1; then pnpm install || rc=$$?; else echo "pnpm not found, skipping"; fi; \
	    elif [ -f "bun.lockb" ]; then \
			if command -v bun >/dev/null 2>&1; then bun install || rc=$$?; else echo "bun not found, skipping"; fi; \
	    elif [ -f "yarn.lock" ] || grep -q '"packageManager".*yarn' package.json 2>/dev/null; then \
			if command -v yarn >/dev/null 2>&1; then yarn install || rc=$$?; else echo "yarn not found, skipping"; fi; \
	    else \
			if command -v npm >/dev/null 2>&1; then npm install || rc=$$?; else echo "npm not found, skipping"; fi; \
	    fi; \
	    cd - >/dev/null; \
	  else \
	    echo "Skipping $${d%/} (no package.json)"; \
	  fi; \
	done; \
	exit $$rc
