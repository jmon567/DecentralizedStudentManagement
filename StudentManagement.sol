// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// --- Base Contract ---
contract Ownable {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Caller is not the owner");
        _;
    }
}

// --- Derived Contract ---
// "is Ownable" tells Solidity to inherit functionality from the Ownable contract
contract StudentManagement is Ownable {

    // Enum for Grade Levels
    // Enums restrict variables to having one of a few predefined values
    enum Grade { Kindergarten, Primary, Secondary, HighSchool, College }

    // Struct to define a Student
    struct Student {
        uint256 id;
        string name;
        uint8 age;
        Grade grade;
        uint256 registeredAt;
    }

    // State Variables
    // A counter to ensure every student gets a unique ID
    uint256 private nextStudentId = 1;
    
    // Mapping to store student data (ID => Student Struct)
    mapping(uint256 => Student) public students;

    // Events
    event StudentRegistered(uint256 id, string name, Grade grade, uint256 registeredAt);

    /**
     * @dev Registers a new student. 
     * Restricted to the owner.
     * ID is auto-assigned to ensure uniqueness.
     */
    function registerStudent(string memory _name, uint8 _age, Grade _grade) public onlyOwner {
        // Validation: Ensure the name is not empty
        require(bytes(_name).length > 0, "Name cannot be empty");

        uint256 currentId = nextStudentId;
        
        // Create the new student in the mapping
        students[currentId] = Student({
            id: currentId,
            name: _name,
            age: _age,
            grade: _grade,
            registeredAt: block.timestamp // 'block.timestamp' is the current time on the blockchain
        });

        emit StudentRegistered(currentId, _name, _grade, block.timestamp);

        // Increment the ID for the next registration
        nextStudentId++;
    }

    /**
     * @dev Retrieves student details by ID.
     */
    function getStudent(uint256 _id) public view returns (string memory, uint8, Grade, uint256) {
        // Error Handling: Check if the student actually exists
        // If the ID is 0 or greater than our counter, it hasn't been created yet.
        require(_id > 0 && _id < nextStudentId, "Student does not exist");

        Student memory s = students[_id];
        return (s.name, s.age, s.grade, s.registeredAt);
    }
}