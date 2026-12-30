#!/usr/bin/env bash
# GanjaloonReflector — clone of Reflector that issues GNJL against the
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
symbol=GNJL

# Vanity-mining inputs — the address opens and closes on 0420.
mask=0xffff00000000000000000000000000000000ffff
target=0x0420000000000000000000000000000000000420

clone_predict GanjaloonReflector "$deployer" \
    "address,string" "$peg" "$symbol" \
    0x0000000000000000000000000000000000000000000000000000000044f4044e
