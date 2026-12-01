# Deploy idpin

Official Agent ID exists only on BNB Chain mainnet:

`0x60B9262456dE011F7d15A54CdD8c48bAaa8B022F`

It is not deployed on BSC testnet. For tests and a testnet broadcast, deploy
`MockAgentId` first, then `IdPin` with that address. For mainnet, pass only
the official registry. Do not spend personal BNB. If a faucet asks for a
card or a deposit, stop.

```bash
# Testnet (chain id 97)
MOCK=$(forge create --broadcast --rpc-url $BSC_TESTNET_RPC --private-key $PK --json src/MockAgentId.sol:MockAgentId | python -c "import sys,json; print(json.load(sys.stdin)['deployedTo'])")
PIN=$(forge create --broadcast --rpc-url $BSC_TESTNET_RPC --private-key $PK --json src/IdPin.sol:IdPin --constructor-args $MOCK | python -c "import sys,json; print(json.load(sys.stdin)['deployedTo'])")

# Mainnet (chain id 56) — official registry only, and only with free faucet gas
# PIN=$(forge create --broadcast --rpc-url $BSC_RPC --private-key $PK --json src/IdPin.sol:IdPin --constructor-args 0x60B9262456dE011F7d15A54CdD8c48bAaa8B022F | python -c "import sys,json; print(json.load(sys.stdin)['deployedTo'])")
```

After a mainnet deploy, verify the source on BscScan and record the address
for the hackathon form. Interacting addresses must hold a real Agent ID,
claimed in the Binance App (Wallet > homepage banner > Agent ID). This
project does not collect keys, pairing codes or seed phrases, and it does
not look up other people's wallets by name.
