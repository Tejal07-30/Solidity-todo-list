// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
enum Priority { Low, Medium, High }

contract TodoList {

    struct Task {
        string description;
        bool completed;
        Priority _priority;
        string category;
        uint256 dueDate;
    }

    mapping(address => Task[]) private userTasks;
    function addTask(
        string memory _description,
        Priority _priority,
        string memory _category,
        uint256 _dueDate
    ) public {
        userTasks[msg.sender].push(
            Task(_description, false, _priority, _category, _dueDate)
        );
}
    function getMyTasks() public view returns (Task[] memory) {
        return userTasks[msg.sender];
    }

    function markCompleted(uint256 _index) public {
        require(_index < userTasks[msg.sender].length, "Invalid index");
        userTasks[msg.sender][_index].completed = true;
    }

    function editTask(uint256 _index, string memory _newDescription) public {
        require(_index < userTasks[msg.sender].length, "Invalid index");
        userTasks[msg.sender][_index].description = _newDescription;
    }

    function removeTask(uint256 _index) public {
        require(_index < userTasks[msg.sender].length, "Invalid index");
        uint256 last = userTasks[msg.sender].length - 1;
        userTasks[msg.sender][_index] = userTasks[msg.sender][last];
        userTasks[msg.sender].pop();
    }

}
