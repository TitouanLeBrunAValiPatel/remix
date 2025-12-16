// SPDX-License-Identifier: MIT
pragma solidity 0.8.31;

contract VotingTP1 {
    
    // 1. Struct Candidate
    struct Candidate {
        uint id;
        string name;
        uint voteCount;
    }

    // 2. State Variables
    mapping(uint => Candidate) public candidates;
    uint[] public candidatesIds; // Array to facilitate iteration
    mapping(address => bool) public hasVoted;
    address public owner;

    // 3. Events (Au moins 2)
    event CandidateRegistered(uint id, string name);
    event Voted(address voter, uint candidateId);

    // 4. Constructor (Assign owner)
    constructor() {
        owner = msg.sender;
    }

    // Fonction pour enregistrer un candidat
    function addCandidate(string memory _name) public {
        require(msg.sender == owner, "Seul l'owner peut ajouter un candidat");

        // Génération d'un ID simple basé sur la longueur du tableau + 1
        uint newId = candidatesIds.length + 1; 

        // Création et stockage du candidat
        candidates[newId] = Candidate(newId, _name, 0);
        candidatesIds.push(newId);

        emit CandidateRegistered(newId, _name);
    }

    // Fonction pour voter
    function vote(uint _id) public {
        require(!hasVoted[msg.sender], "Vous avez deja vote");
        require(candidates[_id].id != 0, "Le candidat n'existe pas");

        // Incrémentation des votes
        candidates[_id].voteCount++;
        
        // Marquer le votant comme ayant voté
        hasVoted[msg.sender] = true;

        emit Voted(msg.sender, _id);
    }
}