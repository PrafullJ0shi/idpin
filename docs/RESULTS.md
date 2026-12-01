# Results

Measured on 1 December 2026. Re-run with `forge test` and
`node --test tests/pin.test.js`.

- Foundry tests: **7 passed, 0 failed.**
- Node rule tests: **3 passed, 0 failed.**
- The suite checks that only a mock Agent ID holder can set or clear a pin,
  that empty and 257-byte pins revert, that a 256-byte pin is accepted, that
  an update keeps a single poster slot, and that the mock ID cannot be
  transferred.

No contract has been broadcast to BNB Chain mainnet from this repository.
Official judging requires a verified mainnet deployment and Agent ID holder
interactions. That step needs BNB for gas. Do not spend personal funds. The
testnet mock path and the deploy script are in `scripts/deploy.md`.
