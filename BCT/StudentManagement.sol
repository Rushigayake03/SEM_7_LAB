
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StudentManagement {

    // Structure to store student details
    struct Student {
        uint rollNo;
        string name;
        uint age;
        string department;
    }

    // Array to store multiple students
    Student[] public students;

    // Event to indicate student addition
    event StudentAdded(uint rollNo, string name);

    // Function to add a student
    function addStudent(
        uint _rollNo,
        string memory _name,
        uint _age,
        string memory _department
    ) public {

        students.push(
            Student(_rollNo, _name, _age, _department)
        );

        emit StudentAdded(_rollNo, _name);
    }

    // Function to retrieve student details
    function getStudent(uint _index)
        public
        view
        returns (uint, string memory, uint, string memory)
    {
        Student memory s = students[_index];

        return (
            s.rollNo,
            s.name,
            s.age,
            s.department
        );
    }

    // Function to get total number of students
    function getStudentCount() public view returns (uint) {
        return students.length;
    }

    // Fallback function
    fallback() external payable {
        emit FallbackCalled(msg.sender, msg.value, msg.data);
    }

    // Event for fallback execution
    event FallbackCalled(
        address sender,
        uint amount,
        bytes data
    );
}
