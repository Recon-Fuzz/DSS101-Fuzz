// SPDX-License-Identifier: GPL-2.0
pragma solidity ^0.8.0;

// Chimera deps
import {BaseSetup} from "@chimera/BaseSetup.sol";
import {vm} from "@chimera/Hevm.sol";

// Managers
import {ActorManager} from "@recon/ActorManager.sol";
import {MockERC20, AssetManager} from "@recon/AssetManager.sol";

// Helpers
import {Utils} from "@recon/Utils.sol";

// Your deps
import "src/Oracle.sol";
import "src/Pool.sol";

abstract contract Setup is BaseSetup, ActorManager, AssetManager, Utils {
    Oracle oracle;
    Pool pool;

    address token0;
    address token1;
    
    /// === Setup === ///
    /// This contains all calls to be performed in the tester constructor, both for Echidna and Foundry
    function setup() internal virtual override {        
        // Mock tokens
        token0 = _newAsset(18);
        token1 = _newAsset(18);

        // Deploy & Setup SUT
        oracle = new Oracle();
        pool = new Pool();

        pool.initialize(token0, token1, false);


        // Mint tokens to tester
        MockERC20(token0).mint(address(this), type(uint88).max);
        MockERC20(token1).mint(address(this), type(uint88).max);

        MockERC20(token0).approve(address(pool), type(uint88).max);
        MockERC20(token1).approve(address(pool), type(uint88).max);
    }

    /// === MODIFIERS === ///
    /// Prank admin and actor
    
    modifier asAdmin {
        vm.prank(address(this));
        _;
    }

    modifier asActor {
        vm.prank(address(_getActor()));
        _;
    }
}
