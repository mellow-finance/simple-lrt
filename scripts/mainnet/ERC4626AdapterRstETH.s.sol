// SPDX-License-Identifier: BUSL-1.1
pragma solidity 0.8.25;

import "../../src/adapters/ERC4626Adapter.sol";
import "@openzeppelin/contracts/utils/Create2.sol";
import "forge-std/Script.sol";

contract Deploy is Script {
    address public constant RSTETH = 0x7a4EffD87C2f3C55CA251080b1343b605f327E3a;

    function run() external {
        uint256 deployerPk = uint256(bytes32(vm.envBytes("HOT_DEPLOYER")));
        vm.startBroadcast(deployerPk);

        ERC4626Adapter adapter = new ERC4626Adapter(RSTETH);
        console.log(address(adapter));

        vm.stopBroadcast();

        // revert("ok");
    }
}
