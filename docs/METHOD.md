# Method

idpin is a public pin board gated by Agent ID.

The Solidity contract `IdPin` takes the registry address in its constructor.
`setPin` and `clearPin` call `agentId.balanceOf(msg.sender)` and revert
`NotAgentIdHolder` when the result is 0. A pin is at most 256 bytes and
cannot be empty. There is no owner, no fee, and no movement of user funds.

The official Agent ID registry is `0x60B9262456dE011F7d15a54CdD8c48bAaa8B022F`
on BNB Chain mainnet (chain id 56). It is a non-transferable ERC-721
(SPACE ID Agent ID, symbol AI). Handles are displayed with `handleOf`, or
from the public SPACE ID API. This product does not offer a search box to
look up other people's wallets by name.

The official registry is not deployed on BSC testnet. `MockAgentId` is a
clearly labelled stand-in for tests: one non-transferable token per wallet,
with a public `mint`. Never pass that mock to a mainnet deploy.

The public page uses the same rules in `docs/pin.js` on a fixture board. It
is a simulator, not the on-chain path.
