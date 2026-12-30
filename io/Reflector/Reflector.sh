#!/usr/bin/env bash
# Reflector — Bitsy 1:1 mirror prototype, deployed via Nick.
# Constructor deps (hardcoded with provenance — update after re-running
# any upstream predict script):
#   Fountain      ← unispring/io/Fountain/   (same repo, the Fountain prototype)
#   ICoinage      ← lepton/io/Lepton/        (the Lepton prototype)
#   GasNameLookup ← uniswap-lookup/io/GasNameLookup/
# MaxSupply: hard cap on per-issue supply. Derived in
#   test/ReflectorFork.t.sol::test_MaxSupplyAtV4Cap as the largest
#   amount that fits V4's maxLiquidityPerTick at tickSpacing=1
#   (9587157493047460367638124612 ≈ 9.587e27); a touch below that
#   for a safety margin.
set -euo pipefail
source "$(git rev-parse --show-toplevel)/lib/crucible/script/proto.sh"

Fountain=0xF00B7d4b15f6b58955365BebCF18EbB6Ff68e090
ICoinage=0x1Eb270F7F09AC3941297Beb72719fC72FDDBe400
GasNameLookup=0x6A5250f352c179b49C6fAAdFb91a35b438A1E400
MaxSupply=9000000000000000000000000000

# Vanity-mining inputs. The `e0a0` suffix is for version 0.10.0. Re-mine
# with the initcodehash that proto_predict writes to the yml.
mask=0xffff00000000000000000000000000000000ffff
target=0xbdbd00000000000000000000000000000000e0a0

proto_predict Reflector 0x0000000000000000000000000000000000000000000000000000000094343305 \
    "constructor(address,address,address,uint128)" \
    "$Fountain" "$ICoinage" "$GasNameLookup" "$MaxSupply"
