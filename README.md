# Alphnology Homebrew tap

Binary packages for Alphnology tools.

## Palomar

Palomar is a local WhatsApp Cloud API emulator with its developer portal and phone
simulator embedded in one binary. macOS and Linux are supported on ARM64 and x86-64.

```sh
brew install alphnology/tap/palomar
palomar --version
palomar
```

Open <http://127.0.0.1:4590/portal> or <http://127.0.0.1:4590/simulator>.

```sh
brew update
brew upgrade palomar
```

The formula installs the published Palomar binary, verifies its SHA-256 checksum,
and requires neither Rust nor Node. Source, configuration and usage documentation:
[alphnology/palomar](https://github.com/alphnology/palomar).

## Updates

Palomar's release workflow generates `Formula/palomar.rb` from verified release
archives and opens an update PR in this tap using the `GH_TOKEN` personal access token.
Automated commits include a sign-off; the workflow does not add a cryptographic signature.
Review the release version and validation before merging. The workflow never
automatically merges updates. Edit the generator in the Palomar repository rather
than changing the generated formula by hand.
