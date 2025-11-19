// echidna ./src/EchidnaExample.sol  --test-mode assertion --test-limit 100000
contract EchidnaExample { 

    constructor() payable {}

    uint256 count;

    function addOne() public {
        count++;
    }

    function checkTwo() public view {
        if(count > 2) {
            assert(false);
        }
    }
}