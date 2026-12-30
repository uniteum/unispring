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

deployer=0xbdBD7a3173282196bE2ead0b5FD6D6Ff0b1DE0a0

peg=0xC5dcc38Fdb167626A727fCe59aaACd563b3Be400 # USDC Lookup
symbol=USA250

# Vanity-mining inputs (captured into the yml).
mask=0xffff00000000000000000000000000000000ffff
target=0x1776000000000000000000000000000000002026

clone_predict USA250Reflector "$deployer" \
    "address,string" "$peg" "$symbol" \
    0x00000000000000000000000000000000000000000000000000000000c2598e83
