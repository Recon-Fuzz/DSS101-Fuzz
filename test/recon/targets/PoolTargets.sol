// SPDX-License-Identifier: GPL-2.0
pragma solidity ^0.8.0;

import {BaseTargetFunctions} from "@chimera/BaseTargetFunctions.sol";
import {BeforeAfter} from "../BeforeAfter.sol";
import {Properties} from "../Properties.sol";
// Chimera deps
import {vm} from "@chimera/Hevm.sol";

// Helpers
import {Panic} from "@recon/Panic.sol";

import "src/Pool.sol";

abstract contract PoolTargets is
    BaseTargetFunctions,
    Properties
{
    /// CUSTOM TARGET FUNCTIONS - Add your own target functions here ///


    /// AUTO GENERATED TARGET FUNCTIONS - WARNING: DO NOT DELETE OR MODIFY THIS LINE ///

    function pool_approve(address spender, uint256 value) public asActor {
        pool.approve(spender, value);
    }

    function pool_burn(address to) public asActor {
        pool.burn(to);
    }

    function pool_claimFees() public asActor {
        pool.claimFees();
    }

    function pool_initialize(address _token0, address _token1, bool _stable) public asActor {
        pool.initialize(_token0, _token1, _stable);
    }

    function pool_mint(address to) public asActor {
        pool.mint(to);
    }

    function pool_permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s) public asActor {
        pool.permit(owner, spender, value, deadline, v, r, s);
    }

    function pool_skim(address to) public asActor {
        pool.skim(to);
    }

    function pool_swap(uint256 amount0Out, uint256 amount1Out, address to, bytes memory data) public asActor {
        pool.swap(amount0Out, amount1Out, to, data);
    }

    function pool_sync() public asActor {
        pool.sync();
    }

    function pool_transfer(address to, uint256 value) public asActor {
        pool.transfer(to, value);
    }

    function pool_transferFrom(address from, address to, uint256 value) public asActor {
        pool.transferFrom(from, to, value);
    }
}