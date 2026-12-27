# homebrew-cluck

Homebrew tap for [cluck](https://github.com/capital-elle/cluck) — the CLU Compiler (kinda) and runtime library.

## Install

Once a `cluck` release is published and `Formula/cluck.rb` is added to this tap:

```sh
brew install capital-elle/cluck/cluck
```

Homebrew installs `llvm@22` automatically. You also need Xcode Command Line Tools (`xcode-select --install`) for the host C++ linker (`c++`).

Currently supported: Apple Silicon (`arm64`), macOS 15+. Release binaries are ad-hoc signed.

## Updating the formula

Each release of `capital-elle/cluck` attaches a generated `cluck.rb` asset (with the release tarball URL and SHA-256). Copy that file to `Formula/cluck.rb` in this repository and commit it.

Verify style before pushing:

```sh
brew style Formula/cluck.rb
```

## License

MIT — see [LICENSE](LICENSE).
