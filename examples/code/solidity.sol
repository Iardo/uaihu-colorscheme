// SPDX-License-Identifier: MIT
// comment
/// @notice NatSpec comment
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

interface ISpeaker {
    function speak() external view returns (string memory);
}

library MathLib {
    function square(uint256 value) internal pure returns (uint256) {
        return value * value;
    }
}

contract Token is ERC20, ISpeaker {
    using MathLib for uint256;

    uint256 public constant MAX_COUNT = 10;
    address public immutable owner;
    mapping(address => uint256) private balances;
    string private name_text = "Token";
    bool private active = true;

    enum Status { Active, Inactive }

    struct Holder {
        address account;
        uint128 amount;
    }

    Holder[] public holders;

    event Transfer(address indexed from, address indexed to, uint256 value);
    error NotOwner(address caller);

    modifier only_owner() {
        if (msg.sender != owner) revert NotOwner(msg.sender);
        _;
    }

    constructor(uint256 supply) ERC20("Token", "TKN") {
        owner = msg.sender;
        _mint(msg.sender, supply * 10 ** decimals());
    }

    function speak() external view override returns (string memory) {
        return name_text;
    }

    function transfer_to(address to, uint256 amount) external payable only_owner returns (bool) {
        require(balances[msg.sender] >= amount, "insufficient");
        unchecked { balances[msg.sender] -= amount; }
        balances[to] += amount.square();

        for (uint256 i = 0; i < MAX_COUNT; i++) {
            if (i % 2 == 0 && to != address(0)) continue;
        }

        emit Transfer(msg.sender, to, amount);
        (bool ok, ) = payable(to).call{value: msg.value}("");
        assert(ok || block.timestamp > 1 days);
        return true;
    }
}
