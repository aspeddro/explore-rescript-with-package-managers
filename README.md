# Exploring ReScript with different package managers

This repository contains minimal ReScript projects used to observe how ReScript builds and Language server resolves dependencies under different JavaScript package managers (npm, pnpm, Yarn, Bun, Deno).

Status

| Package Manager | Setup        | Build      | LSP        | Observations |
|-----------------|--------------|------------|------------| ------------ |
| Npm             |              |            |            |              |
| Deno            |              |            |            |              |
| Deno            |              |            |            |              |
| pnpm basic      |              |            |            |              |
| pnpm global     |              |            |            |              |
| yarn plug play  |              |            |            |              |

Projects

- `deno-with-package-json`
  - Works as expected.
  - Observed: Deno creates a local `node_modules` directory (similar to npm) when a `package.json` is present.

- `deno-without-package-json`
  - Observed: `deno x rescript` builds successfully for the base case. However, if you add a dependency, the build may fail because there is no local `node_modules` — Deno uses the global cache instead.
  - Only works if add `"nodeModulesDir": "auto"` in `deno.json`

- `npm-basic`
  - Works as expected.

- `pnpm-basic`
  - Works as expected. The project has a `node_modules` tree; packages are linked under `node_modules/.pnpm`.

- `pnpm-global`
  - Works as expected. pnpm uses a content-addressable global store (a virtual store) and exposes packages via the project `node_modules` using symlinks/hard-links.

- `yarn-pnp` (Yarn Plug'n'Play with `nodeLinker: pnp`)
  - Observed: Fails to resolve dependencies in these examples (no traditional `node_modules` is created).

- `bun`
  - Works as expected.

Dependency availability (summary)

| Package manager                             | How dependencies are stored or exposed                                                                                                                             |
| ------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| **npm**                                     | Local `node_modules` in the project. `npm install` creates `node_modules` in the current directory when needed. ([npm Docs][1])                                    |
| **Yarn classic / Yarn node-modules linker** | Local `node_modules`, similar to npm. Modern Yarn still supports `node-modules` as one of its official linkers. ([Yarn][2])                                       |
| **Yarn Plug’n’Play**                        | No normal `node_modules`; dependencies are resolved through `.pnp.cjs`, which stores the dependency tree and package locations. ([Yarn][3])                         |
| **Yarn cache**                              | Modern Yarn may use a local `.yarn/cache` when enabled, or a global cache when `enableGlobalCache` is true. ([Yarn][4])                                           |
| **pnpm**                                    | Project has `node_modules`, but packages are linked through `node_modules/.pnpm`; package files are hard-linked from a content-addressable store. ([pnpm][5])      |
| **pnpm global virtual store**               | When enabled, project `node_modules` may contain symlinks to a shared virtual store at `<store-path>/links`. Use `pnpm store path` to find the store path. ([pnpm][6])|
| **Bun**                                     | Bun downloads packages into a global cache (usually `~/.bun/install/cache` or `BUN_INSTALL_CACHE_DIR`); projects typically still get a `node_modules` tree. ([Bun][7])|
| **Deno**                                    | Global cache in `DENO_DIR` by default; local `node_modules` are only created when configured or when using package.json-style workflows. ([Deno][8])              |

References

[1]: https://docs.npmjs.com/downloading-and-installing-packages-locally/?utm_source=chatgpt.com "Downloading and installing packages locally"
[2]: https://yarnpkg.com/features/linkers?utm_source=chatgpt.com "Install modes"
[3]: https://yarnpkg.com/features/pnp?utm_source=chatgpt.com "Plug'n'Play"
[4]: https://yarnpkg.com/features/caching?utm_source=chatgpt.com "Cache strategies"
[5]: https://pnpm.io/symlinked-node-modules-structure?utm_source=chatgpt.com "Symlinked `node_modules` structure"
[6]: https://pnpm.io/global-virtual-store?utm_source=chatgpt.com "Global Virtual Store"
[7]: https://bun.com/docs/pm/global-cache?utm_source=chatgpt.com "Global cache"
[8]: https://docs.deno.com/runtime/packages/?utm_source=chatgpt.com "Dependency management"
