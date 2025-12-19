// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract ToDoList{
    
    struct Task{    // struct for array
        string description;
        bool completed;
    }

    Task[] public tasks;   // Dynamic array declaration

    function addTask(string memory _description)public {      // function to create a task
        tasks.push(Task(_description,false));
    }

    function getTask(uint256 index) public view returns(string memory,bool){   // function to read a task
        require(index<tasks.length,"Invalid Index");
        return(tasks[index].description,tasks[index].completed);
    }

    function toggleCompleted(uint256 index) public{       // function to mark that task is completed or not
        require(index<tasks.length,"Invalid Index");
        tasks[index].completed=!tasks[index].completed;   // change the state of task (true changes into false or vise-versa)
    }

    function updateDescription(uint256 index,string memory _description) public {   // function to update task
        require(index<tasks.length,"Invalid Index");
        tasks[index].description=_description;
    }

    function deleteTask(uint256 index) public{         // function to delete a task
        require(index<tasks.length,"Invalid Index");
        tasks[index]=tasks[tasks.length-1];
        tasks.pop();                                    // remove last
    }

    function getTaskCount() public view returns(uint256){         // function to count no of tasks remain in the arrayS
        return tasks.length;
    }

}