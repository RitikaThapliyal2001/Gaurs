
<style>
    body {
        font-family: Arial, sans-serif;
        margin: 20px;
    }

    .filter-container {
        display: flex;
        gap: 110px;
        align-items: center;
        margin-top: 15px;
    }

    .filter-group {
        display: flex;
        flex-direction: column;
    }

    label {
        font-weight: bold;
        margin-bottom: 5px;
    }

     select {
        padding: 6px 9px 5px 5px;
        width: 150px;
        margin: 5px 0px 6px 1px;
        border-color: #EFEFEF;
    } 

    .page-title {
        font-size: 14px;
        font-weight: 500;
        line-height: 16.8px;
        padding-top: 25px;
    }

    .page-title {
        position: relative;
    }

    .date-filter {
        display: flex;
        align-items: center;
        gap: 8px;
        padding: 10px 16px;
        border: 1px solid #d1d1d1;
        border-radius: 8px;
        background: white;
        cursor: pointer;
        font-size: 14px;
        font-weight: 500;
        transition: 0.3s;
        position: relative;
    }

    .dropdown-menu {
        display: none;
        position: absolute;
        top: 110%;
        left: 0;
        background: white;
        border: 1px solid #d1d1d1;
        border-radius: 8px;
        width: 150px;
        box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
        z-index: 10;
    }

    .dropdown-menu ul {
        list-style: none;
        margin: 0;
        padding: 8px 0;
    }

    .dropdown-menu ul li {
        padding: 10px 16px;
        cursor: pointer;
        font-size: 14px;
    }

    .task-card {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        background: white;
        padding: 16px;
        box-shadow: 0px 0px 23px 4px rgba(0, 0, 0, 0.1);
        border-left: 8px solid #FF8585;
        margin-top: 15px;
    }
    .task-left {
        flex: 1;
        padding-right: 20px;
        margin-right: 195px;
    }

    .user-info {
        font-size: 14px;
        margin-bottom: 8px;
    }

    .user-name {
        font-weight: bold;
    }

    .user-id {
        color: gray;
        margin-left: 10px;
    }

    .department {
        margin-left: 10px;
    }

    .task-title {
        font-weight: bold;
        font-size: 16px;
    }

    .priority {
        font-size: 14px;
        padding: 2px 6px;
        border-radius: 4px;
    }

    .priority.low {
        color: #FF8585;
        border: none;
    }

    .task-right {
        align-items: flex-end;
        margin-right: 0px;
    }

    .dates {
        font-size: 14px;
        margin-bottom: 10px;
    }

    .controls {
        display: flex;
        flex-wrap: wrap;
        gap: 12px;
        align-items: center;
    }

    label {
        font-size: 14px;
    }

    .dropdown {
        padding: 6px 10px;
        border-radius: 4px;
        font-size: 14px;
        cursor: pointer;
    }

    .priority-dropdown {
        background-color: #6ebf4b;
        color: white;
        padding: 4px 6px 6px 2px;
        margin: 10px 9px
    }

    .status-dropdown {
        background-color: #FF8585;
        color: white;
        padding: 4px 6px 6px 2px;
        margin: 10px 9px
    }

    .assigned-dropdown {
        background-color: #FF8585;
        color: white;
        width: 396px;
    }

    .due-date {
        margin-left: 95px
    }

    .dropdown-wrapper {
        position: relative;
        display: inline-block;
        width: 147px;
    }

    .dropdown-text {
        display: flex;
        align-items: center;
        padding: 0px 4px 0px 10px;
        background-color: #fff;
        border: 1px solid #ccc;
        border-radius: 4px;
        cursor: pointer;
    }

    .dropdown-icon svg {
        margin-right: 0px;
        width: 14px;
        height: 16px;
    }

    .date-selector:focus {
        border-color: #aaa;
    }

    .date-selector {
        border: none;
        padding: 1px 2px 1px 2px;
        width: 95px;
        margin: 5px 1px 5px 2px;
    }

    .date-selector:focus {
        outline: none;
    }

    .priority-dropdown:focus {
        outline: none;
    }

    .status-dropdown:focus {
        outline: none;
    }

    .assigned-dropdown:focus {
        outline: none;
    }

    .due-date svg {
        height: 15px;
        width: 14px;
        line-height: normal;
    }

     .select-box{
      background-color: #FF8585; 
      color: white;
      font-size: 16px;
      padding: 8px;
      border: none;
      border-radius: 5px;
      padding: 6px 9px 5px 5px;
        width: 150px;
        margin: 5px 0px 6px 1px;
    }
    .select-box:focus {
        outline: none;
    }

  option {
    background-color: #fff;
    color: #000000;
  }

  .normal-option{
    color:#000000;
  }

  .task-card.low{
    border-left: 8px solid #6ebf4b;
  }  
  .task-card.normal{
    border-left: 8px solid #E1EAF9;
  }
  .task-card.open{
    border-left: 8px solid #00BAFF;
  } 
  
  

</style>


    <div class="filter-container">
        <div class="filter-group">
            <label for="username">User Name</label>
            <select id="username">
                <option>Name</option>
            </select>
        </div>
        <div class="filter-group">
            <label for="department">Department</label>
            <select id="department">
                <option>Structure</option>
            </select>
        </div>
        <div class="filter-group">
            <label for="priority">Priority</label>
            <select id="priority">
                <option>Normal</option>
            </select>
        </div>
        <div class="filter-group">
            <label for="status">Ticket Status</label>
            <select id="status">
                <option>Resolve</option>
            </select>
        </div>
        <div class="filter-group">
            <label for="assigned">Assigned To</label>
            <select id="assigned">
                <option>Name</option>
            </select>
        </div>
        <div class="filter-group">
            <label for="ticketid">Ticket ID</label>
            <select id="ticketid">
                <option>Name</option>
            </select>
        </div>
    </div>

    <div class="col-md-12">
        <div class="d-flex align-items-center justify-content-between dashboard-header">
            <div>
                <h4 class="page-title"><strong>Tickets</strong></h4>
            </div>
            <div class="dropdown">
                <div class="dropdown-wrapper">
                    <span class="dropdown-text">
                        <span class="dropdown-icon">
                            <svg width="14" height="15" viewBox="0 0 14 15" fill="none"
                                xmlns="http://www.w3.org/2000/svg">
                                <path
                                    d="M13.375 5.375H0.625M10.5417 1.125V2.54167M3.45833 1.125V2.54167M11.25 7.5H9.83333M7.70833 7.5H6.29167M4.16667 7.5H2.75M11.25 9.625H9.83333M7.70833 9.625H6.29167M4.16667 9.625H2.75M11.25 11.75H9.83333M7.70833 11.75H6.29167M4.16667 11.75H2.75M11.1083 13.875H2.89167C2.09826 13.875 1.70152 13.875 1.3985 13.7206C1.13195 13.5848 0.915205 13.368 0.779417 13.1015C0.625001 12.7985 0.625 12.4017 0.625 11.6083V4.80833C0.625 4.01492 0.625001 3.61822 0.779417 3.31518C0.915205 3.04861 1.13195 2.83189 1.3985 2.69608C1.70152 2.54167 2.09826 2.54167 2.89167 2.54167H11.1083C11.9017 2.54167 12.2984 2.54167 12.6015 2.69608C12.8681 2.83189 13.0848 3.04861 13.2206 3.31518C13.375 3.61822 13.375 4.01492 13.375 4.80833V11.6083C13.375 12.4017 13.375 12.7985 13.2206 13.1015C13.0848 13.368 12.8681 13.5848 12.6015 13.7206C12.2984 13.875 11.9017 13.875 11.1083 13.875Z"
                                    stroke="black" stroke-linecap="round" />
                            </svg>
                            <select id="status" class="date-selector">
                                <option value="this month" selected>This Month</option>
                                <option value="last month">Last Month</option>
                                <option value="last 3 Months">Last 3 Months</option>
                            </select>
                        </span>
                    </span>
                </div>
            </div>

        </div>


        <div class="task-card" id="taskCard">
            <div class="task-left">
                <div class="user-info">
                    <span class="user-name">Akhilesh Negi</span> <span class="user-id">#456</span>
                    <span class="department"><strong>Department :</strong> Structure</span>
                </div>
                <div class="task-details">
                    <span class="task-title">Task Title</span> <span class="priority low">Low</span>
                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit.Lorem ipsum dolor sit amet, consectetur
                        adipiscing elit.Lorem ipsum dolor sit amet, consectetur adipiscing elit.Lorem ipsum dolor </p>
                </div>
            </div>


            <div class="task-right">
                <div class="dates">
                    <span><strong>Created Date :</strong> 03 Dec, 2024</span>
                    <span class="due-date"><strong>Due Date :</strong> 03 Dec, 2025 <svg width="12" height="12"
                            viewBox="0 0 12 12" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <path
                                d="M11.25 4.25H0.75M8.91667 0.75V1.91667M3.08333 0.75V1.91667M9.5 6H8.33333M6.58333 6H5.41667M3.66667 6H2.5M9.5 7.75H8.33333M6.58333 7.75H5.41667M3.66667 7.75H2.5M9.5 9.5H8.33333M6.58333 9.5H5.41667M3.66667 9.5H2.5M9.38333 11.25H2.61667C1.96328 11.25 1.63655 11.25 1.387 11.1228C1.16749 11.011 0.988992 10.8325 0.877167 10.613C0.750001 10.3635 0.75 10.0367 0.75 9.38333V3.78333C0.75 3.12994 0.750001 2.80324 0.877167 2.55368C0.988992 2.33415 1.16749 2.15568 1.387 2.04383C1.63655 1.91667 1.96328 1.91667 2.61667 1.91667H9.38333C10.0367 1.91667 10.3634 1.91667 10.613 2.04383C10.8325 2.15568 11.011 2.33415 11.1228 2.55368C11.25 2.80324 11.25 3.12994 11.25 3.78333V9.38333C11.25 10.0367 11.25 10.3635 11.1228 10.613C11.011 10.8325 10.8325 11.011 10.613 11.1228C10.3634 11.25 10.0367 11.25 9.38333 11.25Z"
                                stroke="#4D4D4D" stroke-width="0.5" stroke-linecap="round" />
                        </svg>
                    </span>
                </div>
                <div class="controls">
                    <div class="boxes">
                        <label for="priority"><strong>Priority :</strong></label>
                        <select id="mySelect"  onchange="changeBackgroundColor()" class="select-box" id="priorityDropdown">
                            <option value="high">High</option>
                            <option value="low">Low</option>
                            <option value="normal">Normal</option>
                            <option value="open">Open</option>
                        </select>

                        <label for="status1"><strong>Ticket Status :</strong></label>
                        <select id="status1" class="dropdown status-dropdown">
                            <option value="resolve">Resolve</option>
                            <option value="pending">Pending</option>
                            <option value="closed">Closed</option>
                        </select>
                    </div>
                </div>
                <div class="assigned-box">
                    <label for="assigned1"><strong>Assigned To :</strong></label>
                    <select id="assigned1" class="dropdown assigned-dropdown">
                        <option value="arjun">Arjun</option>
                        <option value="rahul">Rahul</option>
                        <option value="neha">Neha</option>
                    </select>
                </div>

            </div>
        </div>


    </div>

<script>
       function changeBackgroundColor() {
      var selectBox = document.getElementById('mySelect');
      var statusBox = document.getElementById('status1');
      var assignedBox = document.getElementById('assigned1');
      var taskCard = document.getElementById('taskCard'); 
      var prioritySpan = taskCard.querySelector('.priority');
      var selectedValue = selectBox.value;
     
      taskCard.classList.remove("high", "low", "normal", "open");
      
      prioritySpan.style.color = "";
      // Change background color based on selected option
      if (selectedValue === "High") {
        selectBox.style.backgroundColor = "#FF8585";
        statusBox.style.backgroundColor = "#FF8585";
        assignedBox.style.backgroundColor = "#FF8585";

        selectBox.style.color = "#fff";
        statusBox.style.color = "#fff";
        assignedBox.style.color = "#fff";

        taskCard.classList.add("high");
        prioritySpan.style.color = "#FF8585";

      } else if (selectedValue === "Low") {
        selectBox.style.backgroundColor = "#73BD1B";
        statusBox.style.backgroundColor = "#73BD1B";
        assignedBox.style.backgroundColor = "#73BD1B";

        selectBox.style.color = "#fff";
        statusBox.style.color = "#fff";
        assignedBox.style.color = "#fff";

        taskCard.classList.add("low");
        prioritySpan.style.color = "#73BD1B";

      } else if (selectedValue === "Normal") {
        selectBox.style.backgroundColor = "#E1EAF9";
        statusBox.style.backgroundColor = "#E1EAF9";
        assignedBox.style.backgroundColor = "#E1EAF9";

        selectBox.style.color = "#000000";
        statusBox.style.color = "#000000";
        assignedBox.style.color = "#000000";

        taskCard.classList.add("normal");
        prioritySpan.style.color = "#E1EAF9";

      } else if (selectedValue === "Open") {
        selectBox.style.backgroundColor = "#00BAFF";
        statusBox.style.backgroundColor = "#00BAFF";
        assignedBox.style.backgroundColor = "#00BAFF";

        selectBox.style.color = "#fff";
        statusBox.style.color = "#fff";
        assignedBox.style.color = "#fff";

        taskCard.classList.add("open");
        prioritySpan.style.color = "#00BAFF";
      }
    }

    

</script>
