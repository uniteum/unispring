#!/usr/bin/env bash
# USA250Reflector — clone of Reflector that issues USA250 against the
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
symbol=USA250

# Vanity-mining inputs (captured into the yml).
mask=0xffff00000000000000000000000000000000ffff
target=0x1776000000000000000000000000000000002026

clone_predict USA250Reflector "$deployer" \
    "address,string" "$peg" "$symbol" \
    0x000000000000000000000000000000000000000000000000000000007ee09a36
