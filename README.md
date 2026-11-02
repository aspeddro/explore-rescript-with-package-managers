# Exploring ReScript with different package managers

This repository contains minimal ReScript projects used to observe how ReScript
builds and Language server resolves dependencies under different JavaScript
package managers (npm, pnpm, Yarn, Bun, Deno).

## Status

The results below summarize the project observations. LSP results have not been
recorded separately.

- npm — `npm-basic`
  - Description: Standard installation with a local `node_modules` directory.
  - Build: Works.
  - Requirements for ReScript: Install the project dependencies.
  - Observations: Works as expected.

- Deno — `deno-with-package-json`
  - Description: Uses `package.json` and a local `node_modules` directory.
  - Build: Works.
  - Requirements for ReScript: Install dependencies with local `node_modules`
    enabled.
  - Observations: Works as expected in this setup.

- Deno — `deno-without-package-json`
  - Description: Uses imports in `deno.json` and the global cache by default.
  - Build: Base case works; may fail with dependencies.
  - Requirements for ReScript: Add `"nodeModulesDir": "auto"` to `deno.json` to
    create local `node_modules`.
  - Observations: The README reports that dependencies require this setting; it
    is not currently enabled in the example.

- pnpm (basic) — `pnpm-basic`
  - Description: Uses a project-local virtual store at `node_modules/.pnpm`,
    backed by pnpm's shared content-addressable store.
  - Build: Works.
  - Requirements for ReScript: Install the project dependencies with the default
    `node_modules` layout.
  - Observations: Works as expected.

- pnpm (global virtual store) — `pnpm-global`
  - Description: Enables `enableGlobalVirtualStore: true`; project
    `node_modules` links to a shared virtual store instead of a project-local
    one.
  - Build: Works.
  - Requirements for ReScript: Install dependencies while retaining the
    project's `node_modules` links.
  - Observations: “Global” refers to the shared virtual store, not a global
    package installation.

- Yarn Plug'n'Play — `yarn-plug-play`
  - Description: Uses `nodeLinker: pnp` and `.pnp.cjs` instead of a traditional
    `node_modules` directory.
  - Build: Fails with dependencies.
  - Requirements for ReScript: Dependency resolution needs a compatible setup;
    no working PnP configuration is documented here.
  - Observations: Fails to resolve dependencies in these examples.

- Bun — `bun-basic`
  - Description: Uses a global cache and a local `node_modules` directory.
  - Build: Works.
  - Requirements for ReScript: Install the project dependencies.
  - Observations: Works as expected.

Dependency availability (summary)

| Package manager                             | How dependencies are stored or exposed                                                                                                                                 |
| ------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **npm**                                     | Local `node_modules` in the project. `npm install` creates `node_modules` in the current directory when needed. ([npm Docs][1])                                        |
| **Yarn classic / Yarn node-modules linker** | Local `node_modules`, similar to npm. Modern Yarn still supports `node-modules` as one of its official linkers. ([Yarn][2])                                            |
| **Yarn Plug’n’Play**                        | No normal `node_modules`; dependencies are resolved through `.pnp.cjs`, which stores the dependency tree and package locations. ([Yarn][3])                            |
| **Yarn cache**                              | Modern Yarn may use a local `.yarn/cache` when enabled, or a global cache when `enableGlobalCache` is true. ([Yarn][4])                                                |
| **pnpm**                                    | Project has `node_modules`, but packages are linked through `node_modules/.pnpm`; package files are hard-linked from a content-addressable store. ([pnpm][5])          |
| **pnpm global virtual store**               | When enabled, project `node_modules` may contain symlinks to a shared virtual store at `<store-path>/links`. Use `pnpm store path` to find the store path. ([pnpm][6]) |
| **Bun**                                     | Bun downloads packages into a global cache (usually `~/.bun/install/cache` or `BUN_INSTALL_CACHE_DIR`); projects typically still get a `node_modules` tree. ([Bun][7]) |
| **Deno**                                    | Global cache in `DENO_DIR` by default; local `node_modules` are only created when configured or when using package.json-style workflows. ([Deno][8])                   |

References

[1]:
  https://docs.npmjs.com/downloading-and-installing-packages-locally/?utm_source=chatgpt.com
  "Downloading and installing packages locally"
[2]: https://yarnpkg.com/features/linkers?utm_source=chatgpt.com "Install modes"
[3]: https://yarnpkg.com/features/pnp?utm_source=chatgpt.com "Plug'n'Play"
[4]:
  https://yarnpkg.com/features/caching?utm_source=chatgpt.com
  "Cache strategies"
[5]:
  https://pnpm.io/symlinked-node-modules-structure?utm_source=chatgpt.com
  "Symlinked `node_modules` structure"
[6]:
  https://pnpm.io/global-virtual-store?utm_source=chatgpt.com
  "Global Virtual Store"
[7]: https://bun.com/docs/pm/global-cache?utm_source=chatgpt.com "Global cache"
[8]:
  https://docs.deno.com/runtime/packages/?utm_source=chatgpt.com
  "Dependency management"
