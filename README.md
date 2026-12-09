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

## License

The chainwall CLI is licensed under BUSL-1.1. See the [CLI repository](https://github.com/okcontract/chainwall-cli-arbitrum) for terms.
