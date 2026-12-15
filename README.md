# OKcontract Homebrew tap

## chainwall

```sh
brew install okcontract/tap/chainwall
```

Builds [chainwall-cli-arbitrum](https://github.com/okcontract/chainwall-cli-arbitrum) from source with Zig and installs:

- `chainwall`: registry, account, policy and transaction CLI
- `chainwall-lsp`: Lambdascript language server
- `miniscript`: Lambdascript compiler, assembler, disassembler and decompiler

Shell completions for zsh and fish, the manual and the `chainwall-operations` agent skill are installed too (`$(brew --prefix)/share/doc/chainwall`).

Homebrew installs Foundry as a dependency, since `chainwall` calls `cast` for wallet and transaction commands. Run `chainwall doctor` to check the Foundry setup without a wallet or RPC.

Supported on Apple Silicon Macs and Linux. The bundled factory addresses target Arbitrum One.

## oksolc

```sh
brew install okcontract/tap/oksolc
brew test okcontract/tap/oksolc
```

If Homebrew asks for trust, run `brew trust --formula okcontract/tap/oksolc`
and repeat the install command.

Homebrew builds [oksolc](https://github.com/okcontract/oksolc) from source
with Zig and installs the CLI, the `libsolc` shared library and its C header.
The CLI includes the [okevm](https://github.com/okcontract/okevm) engine.
Run `oksolc test` in a Solidity project without installing Forge.

Compilation and native tests use up to two jobs by default. Use
`oksolc test --adaptive` to adjust concurrency to the host, or
`oksolc test --no-cache` to skip the persistent compiler cache.

## Licenses

The chainwall CLI is licensed under BUSL-1.1. See the [CLI repository](https://github.com/okcontract/chainwall-cli-arbitrum) for terms.

The oksolc compiler and CLI are distributed under [GPL-3.0](https://github.com/okcontract/oksolc/blob/main/LICENSE.txt).
