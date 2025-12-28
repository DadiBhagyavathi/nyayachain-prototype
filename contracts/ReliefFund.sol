// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ReliefFund {
    enum ImpactLevel { Low, Medium, High }

    mapping(ImpactLevel => uint256) public funds;

    constructor() {
        funds[ImpactLevel.Low] = 1000;
        funds[ImpactLevel.Medium] = 3000;
        funds[ImpactLevel.High] = 5000;
    }

    function getFunds(ImpactLevel level) public view returns (uint256) {
        return funds[level];
    }
}
