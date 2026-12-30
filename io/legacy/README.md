# Legacy contracts

Contracts from before `variant` became a `uint64`, kept as a record. Some are
still in use, but don't deploy any of them to another network: predict a new
address from the current prototype instead. The salt note in
[IPrototype](https://github.com/uniteum/iproto/blob/main/IPrototype.sol) says
why.

crucible's `deploy.sh` and `verify.sh` only look for
`io/<Contract>/<address>.yml`, so they skip this folder. Nothing was edited in
the move, so paths inside the recipes are the old ones. To run a recipe or
verify a contract, check out `fcae1b2`, the last commit before the change. To
predict a current version, copy the recipe to `io/<Contract>/` and replace any
address that comes from a legacy folder, here or in a sibling repo.

`io/predictReflection.sh`, which the token recipes source, stays in `io/` for
new ones.

Fountain `0xF00c0C30CE13f01c77C1F8d60Fc1146014B4E090` takes no variant. It is
here because its PoolManagerLookup,
`0xB001b0342E8bf106c8DdB2f858a8cA15A171e300`, comes from a legacy prototype.

## Where they are deployed

Checked on 2026-12-28 on the 39 networks in `foundry.toml` that answered, out
of 51. Each deployed clone matches the args recorded here.

| Contract | Kind | Address | Networks |
|---|---|---|---|
| BitsyEth | clone | `0xB1754A84257ACeD3572e864B3e6740C5cCa64E74` | Arbitrum |
| BitsyEth | clone | `0xB1754a2737c9A3ED9d6388Ec995C688c9910fe74` | Arbitrum |
| CafeUSDC | clone | `0xCafE46FE138846791eED3E4CeB5F1483e8E9CafE` | Arbitrum |
| CafeUSDC | clone | `0xcaFedcCd70AE9D9776FFD582b9355f30A797cafe` | Arbitrum |
| Dad | clone | `0xDad0302B8b62fe5630f01E283f3654a0CeB30dad` | Arbitrum |
| Dad | clone | `0xdaD1F0F19cc647c046E451b92dEaC059f6552dAD` | Arbitrum |
| Dadda | clone | `0xDadDa032527e34b9F939103a803a7BAd282DADDA` | Arbitrum |
| Dadda | clone | `0xdAdDa344d8EA5c096DB1BbBC0564459fe79daDDa` | Arbitrum |
| Fountain | prototype | `0xF00c0C30CE13f01c77C1F8d60Fc1146014B4E090` | Arbitrum |
| Ganjaloon | clone | `0x0420d519C4E3Cf596b16D8927641453588cb0420` | Arbitrum |
| GanjaloonReflector | clone | `0x0420Df438b95de9C3e739c2F4af256fD6BdA0420` | Arbitrum |
| GiftEth | clone | `0x61F740ecb3555E600D3EB05702346d96cd5a9e74` | Arbitrum |
| GiftEth | clone | `0x61F7A1906fafeb0d2377FFbfb5c6Ee4AaC838e74` | Arbitrum |
| GoodFood | clone | `0x600d59802da5F7ac7FaFdD562c2fe09397f2f00d` | Arbitrum |
| GoodFood | clone | `0x600ddC93E542593C6fA19F689183DD26f49Df00d` | Arbitrum |
| LibertyDollar | clone | `0x1776a00f15aAf8a5a420Ba3a48Bf2f06828e2026` | Arbitrum |
| Momma | clone | `0x3033A6950603E93395E926EdFCD10388eBf3033A` | Arbitrum |
| Momma | clone | `0x3033AbcabA570BE01F669BBc416De31E3A23033A` | Arbitrum |
| Reflector | prototype | `0xBDbd6217ADFe1f3AE9fd4eC4D82d62A3a9baE090` | Arbitrum |
| Reflector | prototype | `0xBdbDe564c4e4dEA7E98BAFa4733fE41158E2e091` | Arbitrum |
| USA250Reflector | clone | `0x1776eFbe669dA18608a8dA4FB53cD26614312026` | Arbitrum |
| USDCReflector | clone | `0x05dD50aD3A40629E62635Ea67Dd17C6a0a3cb388` | Arbitrum |
| USDCReflector | clone | `0x05dd500b6f582Db818Dd0B44F4345963f4a0d13D` | Arbitrum |
| UniteumDollar | clone | `0x11111124e8e330BB17e17dfabAd9645A46Cf1c5d` | Arbitrum |
| UniteumDollar | clone | `0x11111F29eB65327920fcAaC54bf98b66Ed2C1C5d` | Arbitrum |
| UniteumEther | clone | `0x11111C73C5c678bf3F58d5F51541DAB586835e74` | Arbitrum |
| UniteumEther | clone | `0x11111f23395230c29154997CFd9198DbC8FfEE74` | Arbitrum |

## Deployed, with no files here

Seven more tokens were issued on Arbitrum by two contracts in the table above,
Reflector `0xBDbd6217ADFe1f3AE9fd4eC4D82d62A3a9baE090` and USDCReflector
`0x05dD50aD3A40629E62635Ea67Dd17C6a0a3cb388`. No file here records their args,
so each row links the transaction that made the token.

| Name | Symbol | Address | Issued by | Made |
|---|---|---|---|---|
| Dad | 1xETH | `0xc9bbb6EB72517Bb831e8F8B3827cE9B7D9c59D67` | Reflector | [2026-05-15](https://arbiscan.io/tx/0x9c128c813152002ca5e06d2f620b96416272edebc9ff97bea3db3f66919db60b) |
| Dad | 1xUSDC | `0xfD8eaB60F678D86a66B9be80FC4e5372eFE17743` | USDCReflector | [2026-05-15](https://arbiscan.io/tx/0x5af482fa58c32ca2843e117b9e7f43abf2f8a73cda3e040f23c95f1774208b02) |
| Dad | 1xUSDC | `0xf28bC0aaaD13571d8a9449102ecd0FE68b39CC3c` | USDCReflector | [2026-05-15](https://arbiscan.io/tx/0xd72a4a53e0dae1e40c75645358522f5fa3a79e98d8912ef57d9542eeeaa50f45) |
| Dad | 1xUSDC | `0x279358B4808f6808c59ab7DD6795F0e6c896cfD6` | USDCReflector | [2026-05-15](https://arbiscan.io/tx/0x3d9ddce9c7c4bf95eaee0f6011a04c6a0d2bb94d7860bc25e6d7dfe80f9071cf) |
| Gift ETH | 1xETH | `0xFB17c0119577a12b2eD26fe277d64207D05b0Ac7` | Reflector | [2026-05-20](https://arbiscan.io/tx/0x666a7f105b88e43f121bc6bfacd1db369b54f9d326a030e3a07f248ee9fd8885) |
| Uniteum | 1xUSDC | `0x5b7e4affb67B9226638A028Af400bF97eA801d0d` | USDCReflector | [2026-05-15](https://arbiscan.io/tx/0xb016ce48ca1952caa875d5adcf1fb9ecfbccb6a0c8d2c76b785d308c79d82689) |
| Winnie Dollars | 1xUSDC | `0xec8b6c3986B50e4c5d14f27D51694a72CCe320e3` | USDCReflector | [2026-05-22](https://arbiscan.io/tx/0x49a24884eb25a82fb8a42b5db798a31858d60df6c0d9219b5bbbab79ec40b117) |

Earlier versions of Fountain and Reflector are deployed too, with the same salt
problem. Each prototype is followed by its clones. Checked on 2026-12-29 on 39
networks. The last column is a commit on the `proto` branch that still has the
files. USDCReflector's is in uniswap-lookup.

| Contract | Kind | Address | Networks | Files in |
|---|---|---|---|---|
| Fountain | prototype | `0xF0f08B5E12759aEAb670FBC3163230a0225ce071` | Arbitrum | `a8dd2ce` |
| Fountain | clone | `0x10Fb696d651f86b14e2f201fBF085b95C6EBf871` | Arbitrum | none, made on [2026-05-03](https://arbiscan.io/tx/0x536321ee99b41b99d89d2edd2b718921cb8662052ad9472a223aa71b98e3bec6) |
| Fountain1 | clone | `0xF0F1d225A78c1EdcD0f5a9E31398Ed0BA3Dee071` | Arbitrum | `6af0864` |
| Fountain | prototype | `0xf0071849DD48444cf8B2b49C2B394EF1A087e080` | Arbitrum, Ethereum | `40395fa` |
| Fountain1 | clone | `0xf11e17473f8D933CFC439Ef694a0285c8D19e080` | Arbitrum, Ethereum | `40395fa` |
| Reflector | prototype | `0xBDbd73f71A85feccbB20DBB25B21EaD9a457E090` | Arbitrum | `06c304e` |
| USDCReflector | clone | `0x05dD5077b3e6A7dE6000809fDbC137EB61f978f0` | Arbitrum | `979fb7f` |

Ten more tokens were issued by Mimicry and Notable, Reflector's earlier names.
Those two don't have the problem, but the Lepton that made their tokens does:
`0x1EB8901612767C04b3819E8A743ADCe88F9Fe110`.

| Name | Symbol | Address | Networks | Issued by | Made |
|---|---|---|---|---|---|
| Ballard | 1xETH | `0x2bdE2ef8A3CcC908EBd70C330e0D871f609D1c57` | Arbitrum | Notable | [2026-05-10](https://arbiscan.io/tx/0xc75887188c99c8000341f3893b9717eab178c35105aa7d1da25121aec34dd3dd) |
| MOWONO | 1xETH | `0xeFb4Ef68f493CcB9DFe3aF84d2A036f1A0100B85` | Arbitrum | Notable | [2026-05-11](https://arbiscan.io/tx/0xaaf1239cd0b7a280b9c52aae1e9e827baf285270c542f475343e43040cd25df6) |
| Notable | 1xETH | `0x94D674Db463c8319e1233d11f9c5ACB1372Abc28` | Arbitrum, Ethereum | Notable | [2026-05-08](https://arbiscan.io/tx/0xbe1251ac3f58e280bc52f90f7dd98865f6fbcc57300844cebdcbe6a9db7dcead), [2026-05-08](https://etherscan.io/tx/0x33b0ae09d1749d4bfdc443e6d07f5ff61d649d436732dc2101528fa03b97e0e5) |
| Notable Gas | 1xETH | `0x7d3eb0bB540554D3bF46726D6848933f14E26A67` | Arbitrum | Notable | [2026-05-07](https://arbiscan.io/tx/0x349ae443ebc7848a28e184a2aeaf77e17c4667928bced2b85383b2bebdf5f9c6) |
| Raul | 1xUSDC | `0x00B7Fc830Be85bD48065c1D033C6d5527c15fc3c` | Arbitrum | Notable's USDC clone | [2026-05-11](https://arbiscan.io/tx/0x598c61aed018d27c1a5fd07bbb8f7b2d0c968ce0d6a7609acd527a7d1a6e6a43) |
| Stratford | 1xETH | `0xB70380cF06247b4EA664Bc2677Efc775A4Ff973E` | Arbitrum, Ethereum | Notable | [2026-05-08](https://arbiscan.io/tx/0xcf55649dabcc37d49ea29ad379624309d23781709c6be6fbf29d0a99bb1fcba2), [2026-05-08](https://etherscan.io/tx/0x815a14b922c229d1b8613400438d35c712bdd1113d85ba99d2c3ef528aef9820) |
| Stratford | 1xUSDC | `0x9A92eB23b4c729C2009B144eAA40A28fF8F66AA8` | Arbitrum | Notable's USDC clone | [2026-05-07](https://arbiscan.io/tx/0x61064e50c3e0fb4001a292a850a07b56ad06afbc55c29efc96dc5e7794a5ed95) |
| Uniteum ETH | 1xETH | `0x55B7406Fcd3534c26228426A2927588c6E2Cb4F2` | Arbitrum | Mimicry | [2026-05-03](https://arbiscan.io/tx/0x341d313c076dfe606f7caa3998350a93904e1c5eff66762ab5eafdbda592c6a1) |
| Uniteum Gas | 1xETH | `0xa0C5E912e1e64618401D590ED872642A64200927` | Arbitrum | Mimicry | [2026-05-06](https://arbiscan.io/tx/0xbf497d34d11069e91482b40bc8519983cef9ecbcec59f441a6fcb89dbe3ed481) |
| Vancouver | 1xETH | `0x94609936faa4B1b3536e61FBb07E5D18f2c03C21` | Arbitrum | Notable | [2026-05-11](https://arbiscan.io/tx/0x95e5ff1b4a0ba3514d47142626dc464e528eb9097d3c07c8e9a785a62a0f9ada) |
