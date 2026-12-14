
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Banking {

    mapping(address => uint256) public user_account;
    mapping(address => bool) public user_exists;

    // Create bank account
    function create_account() public {
        require(!user_exists[msg.sender], "Account already exists");

        user_account[msg.sender] = 0;
        user_exists[msg.sender] = true;
    }

    // Deposit money
    function deposit() public payable {
        require(user_exists[msg.sender], "Create account first");
        require(msg.value > 0, "Deposit amount must be greater than zero");

        user_account[msg.sender] += msg.value;
    }

    // Withdraw money (amount in Wei)
    function withdraw(uint256 amountInWei) public {
        require(user_exists[msg.sender], "Account does not exist");
        require(amountInWei > 0, "Amount must be greater than zero");
        require(
            user_account[msg.sender] >= amountInWei,
            "Insufficient balance"
        );

        user_account[msg.sender] -= amountInWei;

        (bool success, ) = payable(msg.sender).call{
            value: amountInWei
        }("");

        require(success, "Withdrawal failed");
    }

    // Show balance in Wei
    function user_balance() public view returns (uint256) {
        return user_account[msg.sender];
    }

}
