// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract GovernanceVoting {

    struct Proposal {
        string description;
        uint256 votes;
    }

    uint256 public proposalCount;

    mapping(uint256 => Proposal) public proposals;

    function createProposal(string memory _description) public {
        proposalCount++;

        proposals[proposalCount] = Proposal(
            _description,
            0
        );
    }

    function vote(uint256 proposalId) public {
        proposals[proposalId].votes++;
    }
}