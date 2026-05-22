// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract VotingPowerCalculator {

    function sqrt(uint256 x) public pure returns (uint256 y) {
        uint256 z = (x + 1) / 2;
        y = x;

        while (z < y) {
            y = z;
            z = (x / z + z) / 2;
        }
    }

    function calculateVotingPower(uint256 stake)
        external
        pure
        returns (uint256)
    {
        return sqrt(stake);
    }
}