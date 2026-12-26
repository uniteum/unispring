// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {TestToken} from "./TestToken.sol";
import {ICoinage} from "icoinage/ICoinage.sol";
import {IERC20Metadata} from "ierc20/IERC20Metadata.sol";

/**
 * @notice Mints a {TestToken} at an address derived from every input, so
 * tests can check predicted token addresses against minted ones.
 */
contract TestCoinage is ICoinage {
    function made(
        address maker,
        string calldata name,
        string calldata symbol,
        uint8 decimals,
        uint256 supply,
        uint64 variant
    ) public view returns (bool exists, address home, bytes32 salt) {
        salt = keccak256(abi.encode(maker, name, symbol, decimals, supply)) ^ bytes32(uint256(variant));
        bytes32 initcodehash =
            keccak256(abi.encodePacked(type(TestToken).creationCode, abi.encode(name, symbol, decimals)));
        home = address(uint160(uint256(keccak256(abi.encodePacked(bytes1(0xff), this, salt, initcodehash)))));
        exists = home.code.length > 0;
    }

    function make(string calldata name, string calldata symbol, uint8 decimals, uint256 supply, uint64 variant)
        external
        returns (IERC20Metadata token)
    {
        (bool exists, address home, bytes32 salt) = made(msg.sender, name, symbol, decimals, supply, variant);
        token = IERC20Metadata(home);
        if (!exists) {
            new TestToken{salt: salt}(name, symbol, decimals).mint(msg.sender, supply);
            emit Made(msg.sender, token, name, symbol, decimals, supply, variant);
        }
    }
}
