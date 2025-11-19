// SPDX-License-Identifier: GPL-2.0
pragma solidity ^0.8.0;

import {FoundryAsserts} from "@chimera/FoundryAsserts.sol";

import "forge-std/console2.sol";

import {Test} from "forge-std/Test.sol";
import {TargetFunctions} from "./TargetFunctions.sol";

import {MockERC20} from "@recon/MockERC20.sol";


// forge test --match-contract CryticToFoundry -vv
contract CryticToFoundry is Test, TargetFunctions, FoundryAsserts {
    function setUp() public {
        setup();

        targetContract(address(this));
    }

    // forge test --match-test test_basic_mint -vvv
    function test_basic_mint() public {
        // TODO: add failing property tests here for debugging
        MockERC20(token0).transfer(address(pool), 1e18);
        MockERC20(token1).mint(address(pool), 1e18);
        pool.mint(address(this));

        console2.log("price", oracle.getPrice(address(pool)));
    }

    function test_fuzz_mint(uint256 amt) public { // NOTE: QUICK CLAMP!
        MockERC20(token0).transfer(address(pool), amt);
        MockERC20(token1).mint(address(pool), amt);
        pool.mint(address(this));

        console2.log("price", oracle.getPrice(address(pool)));
    }

    function test_fuzz_mint_correct_1(uint88 amt) public { // NOTE: QUICK CLAMP!
        MockERC20(token0).transfer(address(pool), amt);
        MockERC20(token1).mint(address(pool), amt);
        pool.mint(address(this));

        console2.log("price", oracle.getPrice(address(pool)));
    }
    function test_fuzz_mint_correct_2(uint88 amt) public { // NOTE: QUICK CLAMP!
        if(amt < 1e8) {
            amt += 1e8;
        }

        MockERC20(token0).transfer(address(pool), amt);
        MockERC20(token1).mint(address(pool), amt);
        pool.mint(address(this));

        console2.log("price", oracle.getPrice(address(pool)));

        assertEq(oracle.getPrice(address(pool)), 2e18, "Price is 2e18 since it matches");
    }

    function test_fuzz_manipulation_imbalances(uint88 amt0, uint88 amt1) public { // NOTE: QUICK CLAMP!
        if(amt0 < 1e8) {
            amt0 += 1e8;
        }
        if(amt1 < 1e8) {
            amt1 += 1e8;
        }

        MockERC20(token0).transfer(address(pool), amt0);
        MockERC20(token1).transfer(address(pool), amt1);
        pool.mint(address(this));

        console2.log("price", oracle.getPrice(address(pool)));

        assertEq(oracle.getPrice(address(pool)), 2e18, "Price is 2e18 since it matches");
    }

    // SEEMS LIKE WE'RE SAFE
    // Lack of optimization mode = We'll use Echidna next.

    function test_handlers_work() public {
        asset_mint(address(pool), 1e18);
        switch_asset(0);
        asset_mint(address(pool), 1e18);
        pool_mint(address(this));

        console2.log("totalSupply", pool.totalSupply());
        console2.log("price", oracle.getPrice(address(pool)));
    }
}