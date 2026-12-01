<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/assets/banner-dark.png">
    <img alt="idpin: a public pin for Agent ID holders" src="docs/assets/banner-light.png" width="100%">
  </picture>
</p>

<p align="center">
  <a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-2C4A6E"></a>
  <img alt="Foundry tests: 7 passed" src="https://img.shields.io/badge/forge%20test-7%20passed-2C4A6E">
  <img alt="Rule tests: 3 passed" src="https://img.shields.io/badge/node%20--test-3%20passed-2C4A6E">
</p>

**idpin** is a public pin board. Only an address that holds an Agent ID may
set or clear its own short status line. There is no fee and no movement of
user funds.

**Try the page:** [prafullj0shi.github.io/idpin](https://prafullj0shi.github.io/idpin/)

The page is a simulator of the same rule the contract uses. It is not the
on-chain path. It does not look up other people's wallets by name.

## Why

Agent ID is a non-transferable on-chain name, one per holder. A public pin is
a small, auditable use of that fact: the board only accepts a line from an
address that currently holds an ID.

## Status

Version 0.1.0. What is true today ([full results](docs/RESULTS.md)):

- `forge test` reports 7 passed, 0 failed.
- `node --test tests/pin.test.js` reports 3 passed, 0 failed.
- No contract has been broadcast to BNB Chain mainnet from this repository.

**Mainnet gap.** The official Agent ID hackathon counts contracts on BNB
Chain, verified and open-sourced on BscScan, with Agent ID holder
interactions. The official registry is mainnet-only. A mainnet deploy uses
real BNB for gas. Do not spend personal funds. If a free faucet is available,
follow [scripts/deploy.md](scripts/deploy.md) and verify the source on
BscScan. If a faucet asks for a card or a deposit, stop.

## Use the page

Open the [live page](https://prafullj0shi.github.io/idpin/), or run it locally.

Windows (PowerShell or Command Prompt), with [Node.js 18+](https://nodejs.org)
and, for the contracts, [Foundry](https://book.getfoundry.sh/getting-started/installation):

```powershell
git clone --recursive https://github.com/PrafullJ0shi/idpin
cd idpin
forge test
node --test tests/pin.test.js
npm start
```

Then open http://localhost:8000. If `lib/` is empty, run `forge install`.

The simulator treats you as a mock holder named "demo". Set or clear a pin.
That does not send a transaction.

## Agent ID

- Official registry (BNB Chain mainnet): `0x60B9262456dE011F7d15A54CdD8c48bAaa8B022F`
- Holder check: `balanceOf(address) > 0`
- Claim an Agent ID only inside the Binance App (Wallet > homepage banner >
  Agent ID). This project never asks for a seed phrase, a private key, or a
  pairing code, and it does not offer web QR login for an Agentic Wallet.

## Tests

```powershell
forge test
node --test tests/pin.test.js
```

## Documentation

[Method](docs/METHOD.md) · [Results](docs/RESULTS.md) · [Roadmap](docs/ROADMAP.md) ·
[Changelog](CHANGELOG.md) · [Design notes](DESIGN.md) · [Deploy](scripts/deploy.md)

## Credits

Fonts: Gabarito and Atkinson Hyperlegible (SIL Open Font License). This
project was built with AI-assisted coding. Every figure in the README comes
from a script in this repository and can be re-run.

## Licence

MIT. See [LICENSE](LICENSE).
