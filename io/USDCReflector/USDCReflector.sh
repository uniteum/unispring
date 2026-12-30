#!/usr/bin/env bash
# USDCReflector — clone of Reflector that issues 1xUSDC against the
# chain-local Circle USDC. The peg is the USDC AddressLookup so the
# same prediction holds on every chain.
#
# Deps (hardcoded with provenance — update after re-running any
# upstream predict script):
#   deployer ← unispring/io/Reflector/        (same repo, the Reflector prototype)
#   peg      ← uniswap-lookup/io/USDC/        (sibling repo, the Circle-USDC AddressLookup)
set -euo pipefail
source "$(git rev-parse --show-toplevel)/lib/crucible/script/clone.sh"

deployer=0xBDBda7A80A2D5a85C67Da933624A539a9702e0a0

peg=0xC5dcc38Fdb167626A727fCe59aaACd563b3Be400 # USDC Lookup
symbol=1xUSDC

# Vanity-mining inputs (captured into the yml).
mask=0xffffff0000000000000000000000000000000000
target=0x05dd500000000000000000000000000000000000

variant=0x00000000000000000000000000000000000000000000000000000000000160d4

clone_predict USDCReflector "$deployer" "address,string" "$peg" "$symbol" "$variant"
