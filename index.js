let listContainer = document.getElementById("list-container");
let inputBox = document.getElementById("input-box");

// improvement 1 allow task submission with enter key ---
inputBox.addEventListener("keypress", function(event) {
    if (event.key === "Enter") {
        event.preventDefault(); 
        addTask();
    }
});

function addTask(){
    if (inputBox.value.trim() === ''){
        console.error("Please enter a task before adding."); 
        inputBox.value = ''; // Clear whitespace
        return;
    }
    
    // create new list item
    let task = document.createElement('li')
    task.textContent = inputBox.value.trim();
    listContainer.appendChild(task)
       
    // create delete button
    let span = document.createElement("span");
    span.textContent = "\u00d7"; 
    task.appendChild(span);
    
    inputBox.value = ''; // clr input box
    saveData();
}

//  for checking/unchhecking and deleting tasks
listContainer.addEventListener('click', (el) => {
    if(el.target.tagName === 'LI'){
        el.target.classList.toggle('checked');
        saveData();
    }
    else if(el.target.tagName == 'SPAN'){
        // removes parent list item when the delete span is clicked
        el.target.parentElement.remove();
        saveData();
    }
});

// to save the task list to local storage
function saveData(){
   localStorage.setItem("tasks", listContainer.innerHTML);
}

// to display tasks from local storage on load
function showData(){
  listContainer.innerHTML = localStorage.getItem('tasks');
}

showData();