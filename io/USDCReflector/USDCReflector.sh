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

deployer=0xbDbd19BA42C520A6c7586004bE1425358F68E0a0

peg=0xC5dc1FA4416c7f17b51d6f456283F972a7F1E400 # USDC Lookup
symbol=1xUSDC

# Vanity-mining inputs (captured into the yml).
mask=0xffffff0000000000000000000000000000000000
target=0x05dd500000000000000000000000000000000000

variant=0x0000000000000000000000000000000000000000000000000000000000b52ea1

clone_predict USDCReflector "$deployer" "address,string" "$peg" "$symbol" "$variant"
