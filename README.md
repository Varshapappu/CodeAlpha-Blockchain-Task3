# Polling System Smart Contract

## Overview

The Polling System Smart Contract is a decentralized voting application developed using Solidity. It enables users to participate in a transparent and secure voting process on the Ethereum blockchain.

The contract allows the creation of a poll with multiple options, supports voting within a specified time period, prevents duplicate voting, and determines the winning option after the voting deadline.

## Features

* Create a poll with a title and multiple voting options
* Set a voting deadline
* Allow users to vote securely
* Restrict each wallet address to a single vote
* Store votes using Solidity mappings
* Prevent voting after the deadline
* Determine and return the winning option after voting ends
* Emit events for voting transparency

## Smart Contract Details

### Contract Name

PollingSystem

### Developed Using

* Solidity ^0.8.x
* Remix IDE
* Ethereum Virtual Machine (Remix VM)

## Functionalities

### Poll Creation

The poll is initialized with:

* Poll Title
* Voting Options
* Voting Duration

### Voting

Users can cast a vote by selecting an option index. Each address is allowed to vote only once.

### Vote Validation

The contract validates:

* Voting is still active
* The voter has not voted before
* The selected option is valid

### Winner Declaration

After the voting period ends, the contract calculates and returns the option with the highest number of votes.

## Testing Performed

The following test cases were successfully executed:

1. Contract compilation
2. Contract deployment
3. Poll creation verification
4. Poll title retrieval
5. Poll options retrieval
6. Voting before deadline
7. Double-vote prevention
8. Voting deadline verification
9. Winner determination after poll completion

## Screenshots Included

* Compile.png
* Deploy.png
* PollTitle.png
* VotingDeadline.png
* PollOptions.png
* VoteSuccess.png
* DoubleVoteProtection.png
* WinnerResult.png

## Author

Varsha.K.S

## Internship

CodeAlpha Blockchain Development Internship
