- deno-with-package-json
  - Works perfectly. Deno create a `node_modules` like npm
    - By default Deno stores dependencies in a global cache and creates a local node_modules directory only when your project has a package.json. Control this with the `nodeModulesDir` option in deno.json.
- deno-without-package-json
  - `deno x rescript` build works. But when we add a dependencie `deno x rescript` fail.
    - In this case we dont have a `node_modules`. Deno use the global cache.
- npm-basic
  - Works perfectly.
- pnpm-basic
  - Works perfectly. Project has node_modules, packages are linked through `node_modules/.pnpm`
- pnpm global
  - Works perfectly. pnpm create a `node-modules` using symlinks and hardlinks to a global content-addressable store.
- yarn plug play with `nodeLinker: pnp`
  - Fail with dependencies
- bun
  - Works perfectly.

| Package manager                             | Where dependencies are available to tools                                                                                                                             |
| ------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **npm**                                     | Local `node_modules` in the project. `npm install` creates `node_modules` in the current directory if needed. ([npm Docs][1])                                         |
| **Yarn classic / Yarn node-modules linker** | Local `node_modules`, similar to npm. Modern Yarn also supports `node-modules` as one of its official linkers. ([Yarn][2])                                            |
| **Yarn Plug’n’Play**                        | No normal `node_modules`; dependencies are resolved through `.pnp.cjs`, which stores the dependency tree and package locations. ([Yarn][3])                           |
| **Yarn cache**                              | Modern Yarn may use a local `.yarn/cache` when global cache is disabled, or a global cache when `enableGlobalCache` is true. ([Yarn][4])                              |
| **pnpm**                                    | Project has `node_modules`, but packages are linked through `node_modules/.pnpm`; package files are hard-linked from a content-addressable store. ([pnpm][5])         |
| **pnpm global virtual store**               | When enabled, project `node_modules` may contain symlinks to a shared virtual store at `<store-path>/links`; `pnpm store path` finds the store path. ([pnpm][6])      |
| **Bun**                                     | Bun downloads packages into a global cache, usually `~/.bun/install/cache`, or `BUN_INSTALL_CACHE_DIR`; projects still normally get a `node_modules` tree. ([Bun][7]) |
| **Deno**                                    | Global cache in `DENO_DIR` by default; local `node_modules` only when configured or when using package.json-style workflows. ([Deno][8])                              |

[1]: https://docs.npmjs.com/downloading-and-installing-packages-locally/?utm_source=chatgpt.com "Downloading and installing packages locally"
[2]: https://yarnpkg.com/features/linkers?utm_source=chatgpt.com "Install modes"
[3]: https://yarnpkg.com/features/pnp?utm_source=chatgpt.com "Plug'n'Play"
[4]: https://yarnpkg.com/features/caching?utm_source=chatgpt.com "Cache strategies"
[5]: https://pnpm.io/symlinked-node-modules-structure?utm_source=chatgpt.com "Symlinked `node_modules` structure"
[6]: https://pnpm.io/global-virtual-store?utm_source=chatgpt.com "Global Virtual Store"
[7]: https://bun.com/docs/pm/global-cache?utm_source=chatgpt.com "Global cache"
[8]: https://docs.deno.com/runtime/packages/?utm_source=chatgpt.com "Dependency management"
