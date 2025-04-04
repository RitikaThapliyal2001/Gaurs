<%@ include file="/init.jsp" %>
    <%@ include file="/js/common-js.jsp" %>
        <%@ include file="/ticket-generation-popup.jsp" %>

            <% if(friendlyURL.equals("ticket-generation")){ %>

                <h2 align="center">Ticket Generation Form</h2>

                <div class="form-container">
                    <form id="ticketForm">
                        <label for="appName">Name of the Applicant:</label>
                        <input type="text" id="appName" name="appName" placeholder="Enter Name" required>

                        <label for="departmentName">Department Name:</label>
                        <input type="text" id="departmentName" name="departmentName" placeholder="Enter Department Name"
                            required>

                        <label for="description">Title / Description:</label>
                        <textarea id="description" name="description" placeholder="Enter Title or Description"
                            required></textarea>

                        <button id="ticket-btn" onclick="requestToTicket();" type="button">Submit</button>
                    </form>
                </div>

                <!-- Style for Form which generate Ticket -->
                <style>
                    .form-container {
                        background-color: #fff;
                        padding: 25px 30px;
                        border-radius: 10px;
                        width: 400px;
                        margin: 50px auto;
                        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
                    }

                    label {
                        font-weight: bold;
                        color: #333;
                    }

                    input[type="text"],
                    textarea {
                        width: 100%;
                        padding: 10px;
                        margin-top: 6px;
                        margin-bottom: 16px;
                        border: 1px solid #ccc;
                        border-radius: 6px;
                        box-sizing: border-box;
                    }

                    textarea {
                        resize: vertical;
                    }

                    #ticket-btn {
                        background-color: #4CAF50;
                        color: white;
                        padding: 12px 20px;
                        border: none;
                        border-radius: 6px;
                        cursor: pointer;
                        width: 100%;
                        font-size: 16px;
                    }

                    #ticket-btn:hover {
                        background-color: #45a049;
                    }
                </style>

                <%}%>

                    <%if(friendlyURL.equals("ticket-admin")){ %>

                        <div class="from-content">
                            <div class="container-fluid">
                                <div class="row">
                                    <div class="col-md-2">
                                        <div class="form-group">
                                            <label for="userNameFilter">User Name</label>
                                            <div class="select-wrapper">
                                                <select id="userNameFilter" class="form-control"
                                                onchange="searchTickets();"></select>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-2">
                                        <div class="form-group">
                                            <label for="departmentFilter">Department</label>
                                            <div class="select-wrapper">
                                                <select id="departmentFilter" class="form-control"
                                                onchange="searchTickets();"></select>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-2">
                                        <div class="form-group">
                                            <label for="priorityFilter">Priority</label>
                                            <div class="select-wrapper">
                                                <select id="priorityFilter" class="form-control"
                                                onchange="searchTickets();"></select>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-2">
                                        <div class="form-group">
                                            <label for="statusFilter">Ticket Status</label>
                                            <div class="select-wrapper">
                                                <select id="statusFilter" class="form-control"
                                                onchange="searchTickets();"></select>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-2">
                                        <div class="form-group">
                                            <label for="assignedToFilter">Assigned To</label>
                                            <div class="select-wrapper">
                                                <select id="assignedToFilter" class="form-control"
                                                onchange="searchTickets();"></select>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-2">
                                        <div class="form-group">
                                            <label for="ticketIdFilter">Ticket ID</label>
                                            <div class="select-wrapper">
                                                <select id="ticketIdFilter" class="form-control"
                                                onchange="searchTickets();"></select>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="form-detail">
                            <div class="container-fluid">
                                <div class="row">
                                    <div class="col-md-12">
                                        <div class="d-flex align-items-center justify-content-between dashboard-header">
                                            <div>
                                                <h4 class="page-title"><strong>Tickets</strong></h4>
                                            </div>

                                            <div class="dropdown">
                                                <span class="dropdown-icon">
                                                    <div class="custom-dropdown">
                                                        <svg width="14" height="15" viewBox="0 0 14 15" fill="none"
                                                            xmlns="http://www.w3.org/2000/svg">
                                                            <path
                                                                d="M13.375 5.375H0.625M10.5417 1.125V2.54167M3.45833 1.125V2.54167M11.25 7.5H9.83333M7.70833 7.5H6.29167M4.16667 7.5H2.75M11.25 9.625H9.83333M7.70833 9.625H6.29167M4.16667 9.625H2.75M11.25 11.75H9.83333M7.70833 11.75H6.29167M4.16667 11.75H2.75M11.1083 13.875H2.89167C2.09826 13.875 1.70152 13.875 1.3985 13.7206C1.13195 13.5848 0.915205 13.368 0.779417 13.1015C0.625001 12.7985 0.625 12.4017 0.625 11.6083V4.80833C0.625 4.01492 0.625001 3.61822 0.779417 3.31518C0.915205 3.04861 1.13195 2.83189 1.3985 2.69608C1.70152 2.54167 2.09826 2.54167 2.89167 2.54167H11.1083C11.9017 2.54167 12.2984 2.54167 12.6015 2.69608C12.8681 2.83189 13.0848 3.04861 13.2206 3.31518C13.375 3.61822 13.375 4.01492 13.375 4.80833V11.6083C13.375 12.4017 13.375 12.7985 13.2206 13.1015C13.0848 13.368 12.8681 13.5848 12.6015 13.7206C12.2984 13.875 11.9017 13.875 11.1083 13.875Z"
                                                                stroke="black" stroke-linecap="round" />
                                                        </svg>
                                                        <select id="status" class="date-selector">
                                                            <option value="" selected disabled>Please Select</option>
                                                            <option value="this_month">This Month</option>
                                                            <option value="last_month">Last Month</option>
                                                            <option value="last_three_months">Last Three Months</option>
                                                            <option value="last_Six_months">Last Six Months</option>
                                                            <option value="last_One_Year">Last One Year</option>
                                                        </select>

                                                    </div>

                                                </span>
                                            </div>

                                        </div>

                                        <div id="dataTable">
                                            <!-- here data will append -->
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div id="dataTable">
                            <!-- here data will append -->
                        </div>
                        </div>
                        </div>


                        <!-- div for pagination -->
                        <div id="wrapper">
                            <div id="entryCount" class="entry-count"></div>
                            <div id="pagination">
                            </div>
                        </div>

                        <!-- Style for cards and pagination -->
                        <style>
                            .filter-container {
                                display: flex;
                                gap: 34px;
                                align-items: center;
                                margin-top: 15px;
                                flex-wrap: wrap;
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
                                width: 156px;
                                margin: 5px 0px 6px 1px;
                                border: none;
                                display: inline-flex;
                                align-items: center;
                                padding: 5px 10px;
                                white-space: nowrap;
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
                                color: #73BD1B;
                                border: none;
                            }

                            .priority.normal {
                                color: #E1EAF9;
                                border: none;
                            }

                            .priority.high {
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
                                display: flex;
                                justify-content: space-between;
                            }

                            .task-right .dates input {
                                border: none;
                            }

                            .task-right .dates .form-control {
                                padding: 0 20px 0 0;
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
                                padding: 7px 0px 7px 2px;
                                margin: 10px 0px;
                                width: 137px;
                            }

                            .ticket-status-label {
                                margin: 10px;
                            }

                            .assigned-dropdown {
                                background-color: #FF8585;
                                color: white;
                                width: 364px;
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
                                margin-left: 10px;
                                width: 14px;
                                height: 16px;
                            }

                            /* .date-selector:focus {
                                border-color: #aaa;
                            } */

                            /* .date-selector {
                                border: none;
                                padding: 1px 2px 1px 2px;
                                width: 116px;
                                margin: 5px 1px 5px 2px;

                            } */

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

                            .select-box {
                                background-color: #FF8585;
                                color: white;
                                font-size: 16px;
                                padding: 8px;
                                border: none;
                                border-radius: 5px;
                                padding: 3px 6px 6px 2px;
                                width: 150px;
                                margin: 10px 9px;
                            }

                            .select-box:focus {
                                outline: none;
                            }

                            option {
                                background-color: #fff;
                                color: #000000;
                            }

                            .normal-option {
                                color: #000000;
                            }

                            .task-card.low {
                                border-left: 8px solid #6ebf4b;
                            }

                            .task-card.normal {
                                border-left: 8px solid #E1EAF9;
                            }

                            .task-card.open {
                                border-left: 8px solid #00BAFF;
                            }

                            input[type="date"] {
                                appearance: none !important;
                                padding-right: 9px;
                                text-align: right;
                                width: 112px;
                                position: relative;
                                top: 1px;
                                height:23px;
                            }

                            .due-date {
                                display: flex;
                                align-items: center;
                                gap:8px;
                            }

                            .custom-dropdown {
                                border: 1px solid #EFEFEF;
                                margin-left: 5px;
                            }

                            .recent-ticket-list {
                                text-align: center;
                                padding: 98px 40px;
                            }


                            /*For Pagination*/
                            #pagination {
                                display: flex;
                                justify-content: center;
                                /* Center pagination */
                                align-items: center;
                                /* Add some space above the pagination */
                                margin-right: 15px;

                            }

                            #pagination button {
                                border: 1px solid #e0e0e0;
                                border-radius: 6px;
                                padding: 5px 12px;
                                margin: 0 2px;
                                font-size: 13px;
                                background-color: #fff;
                                color: #333;
                                /* Dark text for better readability */
                                cursor: pointer;
                                transition: background-color 0.3s ease, transform 0.3s ease;
                            }

                            #pagination button:hover {
                                background-color: #f1f1f1;
                                /* Light gray background on hover */
                                transform: translateY(-2px);
                                /* Slight lift effect on hover */
                            }

                            #pagination button:disabled {
                                background-color: #f9f9f9;
                                color: #ccc;
                                cursor: not-allowed;
                                border-color: #d3d3d3;
                            }

                            #pagination button:active {
                                background-color: #e0e0e0;
                                /* Darker background on click */
                                transform: translateY(0);
                                /* Remove lift effect */
                            }

                            #entryCount {
                                font-size: 14px;
                                color: #333;
                                font-weight: bold;
                                margin-left: 18px;
                            }

                            #wrapper {
                                display: flex;
                                justify-content: space-between;
                            }

                            #pagination {
                                display: flex;
                                gap: 10px;
                                
                            }
                            button svg {
                                width: 19px;
                                height: 19px;
                            }
                        </style>

                        <%} %>