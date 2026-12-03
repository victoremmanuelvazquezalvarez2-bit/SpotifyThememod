# LSPatch CLI provenance

The LSPatch command-line JAR is **not stored in this repository** (it is ~12 MB and would dominate the checkout size). It is fetched with a pinned version and checksum:

- Project: [JingMatrix/LSPatch](https://github.com/JingMatrix/LSPatch)
- Release: [v1.2](https://github.com/JingMatrix/LSPatch/releases/tag/v1.2), build 487
- Binary: `lspatch-v1.2-487-release.jar`, placed here as `lspatch.jar`
- SHA-256: `d238fdc414d121b7fa454d8b4ccf420df3a8c97d563761861ff92bd9c5da2165`
- Corresponding source: [v1.2 source tree](https://github.com/JingMatrix/LSPatch/tree/v1.2)
- License: GPL-3.0; see [LSPatch-LICENSE](LSPatch-LICENSE). This external command-line tool is separate from the MIT-licensed Android module.

The pin lives in [`lspatch-pin.env`](lspatch-pin.env), shared by the installer (`installer/lib/lspatch.sh`) and the release packager (`scripts/package-release.sh`).

- Running `installer/install.sh --rootless` from a source checkout downloads the JAR on first use, verifies the SHA-256 against the pin, and caches it at `installer/vendor/lspatch.jar` (git-ignored).
- Release bundles ship the already-verified JAR, so the rootless flow inside an extracted release archive needs no download.
- `--check` mode never downloads; it reports a missing or mismatched JAR instead.

The installer refuses to run a JAR whose checksum differs from the pin. Upgrading requires reviewing CLI behavior, updating `lspatch-pin.env` and re-validating split-set preparation. No floating "latest" release is used at installation time.
