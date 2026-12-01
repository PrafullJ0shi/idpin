<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/assets/banner-dark.png">
    <img alt="idpin: a public pin for Agent ID holders" src="docs/assets/banner-light.png" width="100%">
  </picture>
</p>

<p align="center">
  <a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-2C4A6E"></a>
  <img alt="Solidity 0.8.29" src="https://img.shields.io/badge/solidity-0.8.29-2C4A6E">
  <img alt="BNB Chain: Agent ID" src="https://img.shields.io/badge/BNB%20Chain-Agent%20ID-2C4A6E">
  <img alt="Foundry tests: 7 passed" src="https://img.shields.io/badge/forge%20test-7%20passed-2C4A6E">
  <img alt="Mainnet: not deployed" src="https://img.shields.io/badge/mainnet-not%20deployed-2C4A6E">
</p>

# idpin: a BNB Chain smart contract pin board for Agent ID holders

**idpin** is a Solidity smart contract for BNB Chain where only an address that holds a
Binance Agent ID can post, update or clear one short public status line. Agent ID is a
non-transferable on-chain identity, one per holder, so each pin is tied to a verified holder.
There is no fee and no movement of user funds. Tested with Foundry.

**Live demo:** [prafullj0shi.github.io/idpin](https://prafullj0shi.github.io/idpin/)

![The idpin demo page: a mock holder sets a pin](docs/assets/demo.png)

The page simulates the same rule as the contract with a mock holder named "demo". It does not
send transactions and does not look up anyone's wallet.

## What it does

- `setPin(text)` stores or replaces your line (1 to 256 bytes) if `balanceOf(you) > 0` on the
  Agent ID registry.
- `clearPin()` removes it. Each holder has one slot; updates do not add new entries.
- `getPin`, `posterCount` and `posterAt` let anyone list the board.
- `PinSet` and `PinCleared` events record every change.

## Why it matters

A public board is easy to spam when anyone can post. Checking a non-transferable identity
token on-chain is a simple rule that keeps one line per real holder, with no moderator and no
fee.

## Status

Version 0.1.0. What is true today ([full results](docs/RESULTS.md)):

- `forge test` reports **7 passed, 0 failed**: only a holder can set or clear, empty and
  257-byte pins revert, a 256-byte pin is accepted, an update keeps one slot, and the mock ID
  cannot be transferred.
- `node --test tests/pin.test.js` reports **3 passed, 0 failed** for the page's rule.
- No contract has been deployed to BNB Chain mainnet or testnet from this repository yet.

## Quick start (Windows)

You need [Node.js 18+](https://nodejs.org), [Git](https://git-scm.com) and, for the contracts,
[Foundry](https://book.getfoundry.sh/getting-started/installation). In PowerShell:

```powershell
git clone --recursive https://github.com/PrafullJ0shi/idpin
cd idpin
npm start
```

Open http://localhost:8000, or open `docs/index.html` directly. If `lib/` is empty after the
clone, run `forge install`. The same commands work on macOS and Linux.

## Usage

On the page, type a line and choose **Set pin**, or **Clear pin**.

From another contract or a script:

```solidity
IdPin pin = IdPin(PIN_ADDRESS);
pin.setPin("Shipping the v2 agent this week.");   // reverts unless msg.sender holds an Agent ID
(string memory text, uint64 updatedAt, bool set) = pin.getPin(holder);
```

Deploy steps for BSC testnet (with a mock registry) and BNB Chain mainnet (with the official
registry at `0x60B9262456dE011F7d15A54CdD8c48bAaa8B022F`) are in
[scripts/deploy.md](scripts/deploy.md). Claim an Agent ID only inside the Binance App. This
project never asks for a seed phrase, private key or pairing code.

## How it works

```mermaid
flowchart LR
  H["Holder wallet"] -->|"setPin(text)"| P["IdPin contract"]
  P -->|"balanceOf(holder) > 0 ?"| R["Agent ID registry<br/>(non-transferable)"]
  P -->|"PinSet event"| B["Public board<br/>getPin / posterAt"]
```

`IdPin` reads the registry through the small `IAgentId` interface. Tests use `MockAgentId`, which
mints non-transferable IDs. Details: [docs/METHOD.md](docs/METHOD.md).

## Tests

```powershell
forge test
node --test tests/pin.test.js
```

Results on 1 December 2026: `forge test` 7 passed, 0 failed; `node --test` 3 passed, 0 failed.

## Project structure

```text
src/IdPin.sol         the pin board contract
src/IAgentId.sol      registry interface (balanceOf)
src/MockAgentId.sol   non-transferable mock ID for tests and testnet
test/IdPin.t.sol      Foundry suite
tests/pin.test.js     tests for the page's rule
docs/                 demo page, method, results, roadmap
scripts/deploy.md     testnet and mainnet deploy steps
```

## Documentation

[Method](docs/METHOD.md) · [Results](docs/RESULTS.md) · [Roadmap](docs/ROADMAP.md) ·
[Changelog](CHANGELOG.md) · [Design notes](DESIGN.md) · [Deploy](scripts/deploy.md)

## Roadmap

- Deploy on BSC testnet against `MockAgentId`, then on BNB Chain mainnet against the official
  registry, and verify the source on BscScan.
- Let holders confirm their own transaction in their wallet, with no web QR login.

## Limits

- Not deployed yet, so there are no on-chain holder interactions to show.
- The page is a simulator with a mock holder; it does not read the real registry.
- Not audited. Pins are public and permanent in event logs, even after they are cleared.

## Credits

Fonts: Gabarito and Atkinson Hyperlegible (SIL Open Font License). This project was built with
AI-assisted coding. Every figure in this README comes from a test in this repository and can be
re-run.

## Licence

MIT. See [LICENSE](LICENSE).
