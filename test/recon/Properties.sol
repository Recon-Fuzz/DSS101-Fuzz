// SPDX-License-Identifier: GPL-2.0
pragma solidity ^0.8.0;

import {Asserts} from "@chimera/Asserts.sol";
import {BeforeAfter} from "./BeforeAfter.sol";

abstract contract Properties is BeforeAfter, Asserts {

    function property_price_always_2e18() public {
        if(pool.totalSupply() == 0) { // Edge case of 0 supply
            return;
        }

        eq(oracle.getPrice(address(pool)), 2e18, "Same Price");
    }

    function optimize_price_below() public view returns (int256) {
        if(pool.totalSupply() == 0) { // Edge case of 0 supply
            return 0;
        }

        uint256 price = oracle.getPrice(address(pool));
        if(price < 2e18) {
            return int256(2e18 - price);
        }
        
        return 0;
    }
    function optimize_price_above() public view returns (int256) {
        if(pool.totalSupply() == 0) { // Edge case of 0 supply
            return 0;
        }

        uint256 price = oracle.getPrice(address(pool));
        if(price > 2e18) {
            return int256(price - 2e18);
        }

        return 0;
    }

}