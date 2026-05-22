// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TimelockController {

    mapping(uint256 => uint256) public queued;

    function queue(uint256 proposalId, uint256 eta) external {
        queued[proposalId] = eta;
    }

    function isReady(uint256 proposalId)
        external
        view
        returns (bool)
    {
        return block.timestamp >= queued[proposalId];
    }
}