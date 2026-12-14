
 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract EmployeeManagement {

    // Structure to store employee details
    struct Employee {
        uint256 id;
        string name;
        uint256 salary;
        string joiningDate;
    }

    // Array to store multiple employees
    Employee[] public employees;

    // Add employee details
    function addEmployee(
        uint256 _id,
        string memory _name,
        uint256 _salary,
        string memory _joiningDate
    ) public {
        employees.push(Employee(_id, _name, _salary, _joiningDate ));
    }

    // Get employee details using array index
    function getEmployee(uint256 index)
        public
        view
        returns (uint256,string memory,uint256,string memory)
    {

        Employee memory emp = employees[index];

        return (
            emp.id,
            emp.name,
            emp.salary,
            emp.joiningDate
        );
    }

    // Get total number of employees
    function getEmployeeCount() public view returns (uint256) {
        return employees.length;
    }
}
