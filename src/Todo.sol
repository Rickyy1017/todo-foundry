// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract Todo{

    struct Task {
        uint id;
        string title;
        bool isDone;
        uint timeDone;
    }

    mapping(address => Task[]) private newTasks;
    mapping(address => uint) private newTaskCount;

    event TaskCreated(address indexed user, uint id, string title);
    event TaskCompleted(address indexed user, uint id);
    event TaskDeleted(address indexed user, uint id);

    function createTask(string calldata _title) external {
        require(bytes(_title).length > 0, "Title empty");
        userTaskCount[msg.sender] ++;

        Task memory newTask = Task({
            id: userTaskCount[msg.sender],
            title: _title,
            isDone: false,
            timeDone: 0
        }) ;

        userTasks[msg.sender].push(newTask);
        emit TaskCreated(msg.sender, _title);
    }

    function getTasks() external view returns(Task[] memory){
        return userTasks[msg.sender];
    }

    function markCompleted(uint _id) external {
        Task storage tasks = userTasks[msg.sender];
        for(uint i = 0; i < tasks; i++){
            if(tasks[i].id == _id){
                require(!tasks[i].isDone, "Already completed!");
                tasks[i].isDone = true;
                tasks[i].timeDone = block.timestamp;

                emit TaskCompleted(msg.sender, _id);
                return;

            }
        }
        revert("Task not found");
    }

    function deleteTask(uint _id) external {
        Task storage tasks = userTasks[msg.sender];

        for(uint i = 0; i < tasks.length; i++){
            if(tasks[i].id == _id){
                tasks[i] = tasks[tasks.length - 1];
                tasks.pop();

                emit TaskDeleted(msg.sender, uint _id);
                return;
            }
        }
        revert("Task not found");
    }


}