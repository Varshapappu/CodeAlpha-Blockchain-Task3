// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title PollingSystem
 * @author Varsha
 * @notice A decentralized voting system with deadline-based polling.
 */

contract PollingSystem {

    string public pollTitle;
    string[] public pollOptions;
    uint256 public votingDeadline;
    address public pollCreator;

    mapping(uint256 => uint256) public voteCount;
    mapping(address => bool) public hasVoted;

    event PollCreated(
        string title,
        uint256 deadline
    );

    event VoteSubmitted(
        address voter,
        uint256 optionIndex
    );

    constructor(
        string memory _title,
        string[] memory _options,
        uint256 _durationInMinutes
    ) {
        require(_options.length >= 2, "Minimum 2 options required");

        pollTitle = _title;
        pollOptions = _options;
        votingDeadline =
            block.timestamp +
            (_durationInMinutes * 1 minutes);

        pollCreator = msg.sender;

        emit PollCreated(
            _title,
            votingDeadline
        );
    }

    function vote(uint256 optionIndex) public {

        require(
            block.timestamp < votingDeadline,
            "Voting period ended"
        );

        require(
            !hasVoted[msg.sender],
            "You have already voted"
        );

        require(
            optionIndex < pollOptions.length,
            "Invalid option"
        );

        voteCount[optionIndex]++;

        hasVoted[msg.sender] = true;

        emit VoteSubmitted(
            msg.sender,
            optionIndex
        );
    }

    function getOptions()
        public
        view
        returns (string[] memory)
    {
        return pollOptions;
    }

    function getWinningOption()
        public
        view
        returns (
            string memory winner,
            uint256 votes
        )
    {
        require(
            block.timestamp >= votingDeadline,
            "Voting still active"
        );

        uint256 highestVotes = 0;
        uint256 winnerIndex = 0;

        for (
            uint256 i = 0;
            i < pollOptions.length;
            i++
        ) {
            if (
                voteCount[i] > highestVotes
            ) {
                highestVotes = voteCount[i];
                winnerIndex = i;
            }
        }

        return (
            pollOptions[winnerIndex],
            highestVotes
        );
    }

    function remainingTime()
        public
        view
        returns (uint256)
    {
        if (
            block.timestamp >= votingDeadline
        ) {
            return 0;
        }

        return votingDeadline - block.timestamp;
    }
}