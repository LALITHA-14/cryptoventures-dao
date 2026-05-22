// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract DAOGovernance {

    enum ProposalState {
        Pending,
        Active,
        Defeated,
        Queued,
        Executed,
        Canceled
    }

    struct Proposal {
        uint256 id;
        address proposer;
        address recipient;
        uint256 amount;
        string description;
        uint256 forVotes;
        uint256 againstVotes;
        bool executed;
    }

    uint256 public proposalCount;

    mapping(uint256 => Proposal) public proposals;

    event ProposalCreated(
        uint256 indexed proposalId,
        address indexed proposer,
        uint256 amount
    );

    function propose(
        address recipient,
        uint256 amount,
        string memory description
    ) external {

        proposalCount++;

        proposals[proposalCount] = Proposal({
            id: proposalCount,
            proposer: msg.sender,
            recipient: recipient,
            amount: amount,
            description: description,
            forVotes: 0,
            againstVotes: 0,
            executed: false
        });

        emit ProposalCreated(
            proposalCount,
            msg.sender,
            amount
        );
    }
}