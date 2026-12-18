// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
contract Wallet {
    mapping(address => uint256) public balances;
    struct Operation { uint8 kind; address counterparty; uint256 amount; uint256 time; }
    mapping(address => Operation[]) private history;
    event Deposit(address indexed user, uint256 amount);
    event Transfer(address indexed from, address indexed to, uint256 amount);
    event Withdrawal(address indexed user, uint256 amount);
    function deposit() external payable {
        require(msg.value > 0, "Zero amount");
        balances[msg.sender] += msg.value;
        history[msg.sender].push(Operation(0,msg.sender,msg.value,block.timestamp));
        emit Deposit(msg.sender,msg.value);
    }
    function transfer(address to, uint256 amount) external {
        require(to != address(0) && to != msg.sender, "Invalid recipient");
        require(amount > 0 && balances[msg.sender] >= amount, "Invalid amount");
        balances[msg.sender] -= amount;
        balances[to] += amount;
        history[msg.sender].push(Operation(1,to,amount,block.timestamp));
        history[to].push(Operation(2,msg.sender,amount,block.timestamp));
        emit Transfer(msg.sender,to,amount);
    }
    function withdraw(uint256 amount) external {
        require(amount > 0 && balances[msg.sender] >= amount, "Invalid amount");
        balances[msg.sender] -= amount;
        history[msg.sender].push(Operation(3,msg.sender,amount,block.timestamp));
        (bool ok,) = payable(msg.sender).call{value:amount}("");
        require(ok,"Payment failed");
        emit Withdrawal(msg.sender,amount);
    }
    function count() external view returns(uint256) { return history[msg.sender].length; }
    function operation(uint256 i) external view returns(Operation memory) { return history[msg.sender][i]; }
}
