<%@ include file="/init.jsp" %>
    <%@ include file="/ticket-generation-popup.jsp" %>
        <%-- <%@ include file="/ticket-admin-detail.jsp" %> --%>
            <portlet:resourceURL var="ticketGenerationAppUrl" id="/ticket/generation/app"></portlet:resourceURL>
            <portlet:resourceURL var="ticketDetailGettingURL" id="/ticket/detail/getting"></portlet:resourceURL>
            <portlet:resourceURL var="ticketUpdateDataURL" id="/ticket/update/Data"></portlet:resourceURL>
            <portlet:resourceURL var="gettingDistinctCategory" id="/getting/distinct/Data"></portlet:resourceURL>
            <portlet:resourceURL var="searchTicketsURL" id="/getting/search/Data"></portlet:resourceURL>
            <% String friendlyURL="" ;
                if(themeDisplay.getLayout().getFriendlyURL().contains("/ticket-generation-page")){
                friendlyURL="ticket-generation" ; }
                if(themeDisplay.getLayout().getFriendlyURL().contains("/ticket-admin-page")){ friendlyURL="ticket-admin"
                ; } %>
                <% if(friendlyURL.equals("ticket-generation")){ %>

                    <h2 align="center">Ticket Generation Form</h2>

                    <div class="form-container">
                        <form id="ticketForm">
                            <label for="appName">Name of the Applicant:</label>
                            <input type="text" id="appName" name="appName" placeholder="Enter Name" required>

                            <label for="departmentName">Department Name:</label>
                            <input type="text" id="departmentName" name="departmentName"
                                placeholder="Enter Department Name" required>

                            <label for="description">Title / Description:</label>
                            <textarea id="description" name="description" placeholder="Enter Title or Description"
                                required></textarea>

                            <button id="ticket-btn" onclick="requestToTicket();" type="button">Submit</button>
                        </form>
                    </div>
                    <style>
                        body {
                            font-family: Arial, sans-serif;
                            background-color: #f4f7f8;
                        }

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



                    <script>
                        function requestToTicket() {
                            ticketGeneration();
                        }
                        function ticketGeneration() {
                            var applicantName = $("#appName").val().trim();
                            var departmentName = $("#departmentName").val().trim();
                            var description = $("#description").val().trim();
                            var referenceNumber = $("#reference_number").val().trim();

                            if (applicantName === "" || departmentName === "" || description === "") {
                                alert("Please fill all required fields.");
                                return;
                            }
                            $.ajax({
                                type: "POST",
                                url: "${ticketGenerationAppUrl}",
                                data: {
                                    "<portlet:namespace/>applicantName": applicantName,
                                    "<portlet:namespace/>departmentName": departmentName,
                                    "<portlet:namespace/>description": description,
                                    "<portlet:namespace/>referenceNumber": referenceNumber,
                                },

                                success: function (data) {
                                    var parsedData = JSON.parse(data);
                                    var nameofDepartment = parsedData.departmentName;
                                    var reference_Number = parsedData.referenceNumber;
                                    var nameofApplicant = parsedData.applicantName;
                                    $("#applicant_name").text(nameofApplicant);
                                    $("#department_name").text(nameofDepartment);
                                    $("#reference_number").text(reference_Number);

                                    $("#popupOverlay").fadeIn();
                                    resetFields();
                                },
                                error: function (data) { },
                            });
                        }
                        function closePopup() {
                            $("#popupOverlay").fadeOut();
                        }
                        function resetFields() {
                            $("#appName").val('');
                            $("#departmentName").val('');
                            $("#description").val('');
                            $("#reference_number").val('');
                        }




                    </script>

                    <%}%>

                        <%if(friendlyURL.equals("ticket-admin")){ %>


                            <div class="container-fluid">
                                <div class="row">
                                    <div class="col-md-12">
                                        <div class="filter-container">
                                            <div class="filter-group">
                                                <label for="userNameFilter">User Name</label>
                                                <select id="userNameFilter"
                                                    onfocus="gettingDistinctDepartment('nameOfApplicant')"></select>
                                            </div>

                                            <div class="filter-group">
                                                <label for="departmentFilter">Department</label>
                                                <select id="departmentFilter"
                                                    onfocus="gettingDistinctDepartment('departmentName')"></select>
                                            </div>

                                            <div class="filter-group">
                                                <label for="priorityFilter">Priority</label>
                                                <select id="priorityFilter"
                                                    onfocus="gettingDistinctDepartment('priority')"></select>
                                            </div>

                                            <div class="filter-group">
                                                <label for="statusFilter">Ticket Status</label>
                                                <select id="statusFilter"
                                                    onfocus="gettingDistinctDepartment('ticketStatus')"></select>
                                            </div>

                                            <div class="filter-group">
                                                <label for="assignedToFilter">Assigned To</label>
                                                <select id="assignedToFilter"
                                                    onfocus="gettingDistinctDepartment('assignedTo')"></select>
                                            </div>

                                            <div class="filter-group">
                                                <label for="ticketIdFilter">Ticket ID</label>
                                                <select id="ticketIdFilter"
                                                    onfocus="gettingDistinctDepartment('referenceNumber')"></select>
                                            </div>
                                        </div>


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
                                                            <option>This Month</option>
                                                            <option>Last Month</option>
                                                            <option>Last 3 Months</option>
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




                            <Script>
                                $(document).ready(function () {
                                    ticketDetailGetting();
                                });


                                function ticketDetailGetting() {
                                    $.ajax({
                                        type: "POST",
                                        url: "${ticketDetailGettingURL}",
                                        data: {},
                                        success: function (response) {
                                            var parsedData = JSON.parse(response);
                                            console.log("Parsed Data:", parsedData.jsonAray);

                                            $("#dataTable").empty();

                                            var reversedArray = parsedData.jsonAray.reverse();
                                            if (reversedArray.length === 0) {
                                                // No data found case
                                                /*   $("#dataTable").append(`<h2 class="ticket-heading">🚫 No Ticket Details Available</h2>`); */
                                            } else {
                                                /*    $("#dataTable").append(`<h2 class="ticket-heading">🎫 Ticket Details</h2>`); */

                                                $.each(reversedArray, function (index, entry) {
                                                    if (entry.dueDate) {
                                                        var dateTimeString = entry.dueDate;
                                                        var onlyDate = dateTimeString.substring(0, 10);
                                                    }
                                                    if (entry.createdDate) {
                                                        var dateTime = entry.createdDate;
                                                        var createDate = dateTime.substring(0, 10);
                                                    }

                                                    console.log(entry);

                                                    var priorityClass = "";
                                                    if (entry.priority === "Low") {
                                                        priorityClass = "low";
                                                    } else if (entry.priority === "Normal") {
                                                        priorityClass = "normal";
                                                    } else if (entry.priority === "High") {
                                                        priorityClass = "high";
                                                    } else if (entry.priority === "Open") {
                                                        priorityClass = "open";
                                                    }

                                                    var newCard = "<div class='task-card " + priorityClass + "' id='taskCard'>" +
                                                        "<div class='task-left'>" +
                                                        "<div class='user-info'>" +
                                                        "<span class='user-name'>" + entry.nameOfApplicant + "</span> <span class='user-id'>#" + entry.referenceNumber + "</span>" +
                                                        "<span class='department'><strong>Department :</strong> " + entry.departmentName + "</span>" +
                                                        "</div>" +
                                                        "<div class='task-details'>" +
                                                        "<span class='task-title'>Task Title</span> <span class='priority " + priorityClass + "'>" + entry.priority + "</span>" +
                                                        "<p>" + entry.description + "</p>" +
                                                        "</div>" +
                                                        "</div>" +
                                                        "<div class='task-right'>" +
                                                        "<div class='dates'>" +
                                                        "<span><strong>Created Date :</strong> " + createDate + "</span>" +


                                                        /* "<span class='due-date'><strong>Due Date :</strong> " + onlyDate + 
                                                        "<svg width='12' height='12' viewBox='0 0 12 12' fill='none' xmlns='http://www.w3.org/2000/svg'>" +
                                                            "<path d='M11.25 4.25H0.75M8.91667 0.75V1.91667M3.08333 0.75V1.91667M9.5 6H8.33333M6.58333 6H5.41667M3.66667 6H2.5M9.5 7.75H8.33333M6.58333 7.75H5.41667M3.66667 7.75H2.5M9.5 9.5H8.33333M6.58333 9.5H5.41667M3.66667 9.5H2.5M9.38333 11.25H2.61667C1.96328 11.25 1.63655 11.25 1.387 11.1228C1.16749 11.011 0.988992 10.8325 0.877167 10.613C0.750001 10.3635 0.75 10.0367 0.75 9.38333V3.78333C0.75 3.12994 0.750001 2.80324 0.877167 2.55368C0.988992 2.33415 1.16749 2.15568 1.387 2.04383C1.63655 1.91667 1.96328 1.91667 2.61667 1.91667H9.38333C10.0367 1.91667 10.3634 1.91667 10.613 2.04383C10.8325 2.15568 11.011 2.33415 11.1228 2.55368C11.25 2.80324 11.25 3.12994 11.25 3.78333V9.38333C11.25 10.0367 11.25 10.3635 11.1228 10.613C11.011 10.8325 10.8325 11.011 10.613 11.1228C10.3634 11.25 10.0367 11.25 9.38333 11.25Z' stroke='#4D4D4D' stroke-width='0.5' stroke-linecap='round' />" +
                                                        "</svg>" +
                                                        "</span>" + */

                                                        "<p class='mb-0 due-date'><strong>Due Date:</strong> \
	                                <input type='date' value='" + onlyDate + "' onchange=\"ticketUpdateData('" + entry.id + "', 'dueDate', this.value)\"/> \
	                            </p>" +
                                                        "</div>" +
                                                        "<div class='controls'>" +
                                                        "<div class='boxes'>" +
                                                        "<label for='priority'><strong>Priority :</strong></label>" +
                                                        "<select id='mySelect' onchange=\"ticketUpdateData('" + entry.id + "', 'priority', this.value);changeBackgroundColor(this,this.value);\" class='select-box'>" +
                                                        "<option " + (entry.priority == 'Low' ? 'selected' : '') + ">Low</option>" +
                                                        "<option " + (entry.priority == 'Normal' ? 'selected' : '') + ">Normal</option>" +
                                                        "<option " + (entry.priority == 'High' ? 'selected' : '') + ">High</option>" +
                                                        "</select>" +
                                                        "<label for='status1'class='mr-2'><strong>Ticket Status :</strong></label>" +
                                                        "<select  id='status1' onchange=\"ticketUpdateData('" + entry.id + "', 'ticketStatus', this.value)\" class='dropdown status-dropdown'>" +
                                                        "<option " + (entry.ticketStatus == 'Open' ? 'selected' : '') + ">Open</option>" +
                                                        "<option " + (entry.ticketStatus == 'In Progress' ? 'selected' : '') + ">In Progress</option>" +
                                                        "<option " + (entry.ticketStatus == 'Resolved' ? 'selected' : '') + ">Resolved</option>" +
                                                        "<option " + (entry.ticketStatus == 'Closed' ? 'selected' : '') + ">Closed</option>" +
                                                        "</select>" +
                                                        "</div>" +
                                                        "</div>" +
                                                        "<div class='assigned-box'>" +
                                                        "<label for='assigned1' class='mr-2'><strong>Assigned To :</strong></label>" +
                                                        "<select id='assigned1' onchange=\"ticketUpdateData('" + entry.id + "', 'assignedTo', this.value)\" class='dropdown assigned-dropdown'>" +
                                                        "<option value='' " + (!entry.assignedTo ? 'selected' : '') + ">Please Select</option>" +
                                                        "<option " + (entry.assignedTo == 'Arjun' ? 'selected' : '') + ">Arjun</option>" +
                                                        "<option " + (entry.assignedTo == 'Akhil' ? 'selected' : '') + ">Akhil</option>" +
                                                        "<option " + (entry.assignedTo == 'Sahil' ? 'selected' : '') + ">Sahil</option>" +
                                                        "</select>" +
                                                        "</div>" +
                                                        "</div>" +
                                                        "</div>";

                                                    $("#dataTable").append(newCard);
                                                    var selectBox = $("#dataTable").find(".task-card:last .select-box");
                                                    changeBackgroundColor(selectBox[0], entry.priority);
                                                });
                                            }
                                        },
                                        error: function (xhr) {
                                            alert("Error fetching categories: " + xhr.responseText);
                                        }
                                    });
                                }
                                const isLoaded = {};

                                function gettingDistinctDepartment(fieldName) {
                                    let selectId = "";
                                    if (fieldName === 'departmentName') selectId = "departmentFilter";
                                    else if (fieldName === 'priority') selectId = "priorityFilter";
                                    else if (fieldName === 'ticketStatus') selectId = "statusFilter";
                                    else if (fieldName === 'assignedTo') selectId = "assignedToFilter";
                                    else if (fieldName === 'referenceNumber') selectId = "ticketIdFilter";
                                    else if (fieldName === 'nameOfApplicant') selectId = "userNameFilter";

                                    // If already loaded, skip
                                    if (isLoaded[selectId]) return;

                                    $("#" + selectId).empty();
                                    $("#" + selectId).append("<option value=''>Please Select</option>");

                                    $.ajax({
                                        type: "POST",
                                        url: "${gettingDistinctCategory}",  // Make sure this resolves properly from JSP
                                        data: {
                                            "<portlet:namespace/>fieldName": fieldName,
                                        },
                                        success: function (data) {
                                            let response = jQuery.parseJSON(data);
                                            let stages = response.data;

                                            $.each(stages, function (key, value) {
                                                $("#" + selectId).append("<option value='" + value.trim() + "'>" + value.trim() + "</option>");
                                            });
                                            isLoaded[selectId] = true;  // Mark as loaded
                                        },
                                        error: function (data) {
                                            console.log("Error fetching data for " + fieldName);
                                        },
                                    });
                                }

                                function searchTickets() {
                                    let user = $('#userNameFilter').val();
                                    let dept = $('#departmentFilter').val();
                                    let priority = $('#priorityFilter').val();
                                    let status = $('#statusFilter').val();
                                    let assigned = $('#assignedToFilter').val();
                                    let ticketId = $('#ticketIdFilter').val();

                                    $.ajax({
                                        type: "POST",
                                        url: "${searchTicketsURL}",
                                        data: {
                                            "<portlet:namespace/>userName": user,
                                            "<portlet:namespace/>department": dept,
                                            "<portlet:namespace/>priority": priority,
                                            "<portlet:namespace/>status": status,
                                            "<portlet:namespace/>assignedTo": assigned,
                                            "<portlet:namespace/>ticketId": ticketId
                                        },
                                        success: function (response) {
                                            var parsedData = JSON.parse(response);
                                            console.log("Parsed Data:", parsedData.jsonAray);

                                            $("#dataTable").empty();

                                            var reversedArray = JSON.parse(response).reverse();
                                            if (reversedArray.length === 0) {
                                                // No data found case
                                                $("#dataTable").append(`<h2 class="ticket-heading">🚫 No Ticket Details Available</h2>`);
                                            } else {
                                                $("#dataTable").append(`<h2 class="ticket-heading">🎫 Ticket Details</h2>`);

                                                $.each(reversedArray, function (index, entry) {
                                                    if (entry.dueDate) {
                                                        var dateTimeString = entry.dueDate;
                                                        var onlyDate = dateTimeString.substring(0, 10);
                                                    }
                                                    if (entry.createdDate) {
                                                        var dateTime = entry.createdDate;
                                                        var createDate = dateTime.substring(0, 10);
                                                    }
                                                    console.log(entry);

                                                    var priorityClass = "";
                                                    var priorityMetaClass = "";

                                                    if (entry.priority === "Low") {
                                                        priorityClass = "priority-low";
                                                        priorityMetaClass = "meta-low";
                                                    } else if (entry.priority === "Normal") {
                                                        priorityClass = "priority-normal";
                                                        priorityMetaClass = "meta-normal";
                                                    } else if (entry.priority === "High") {
                                                        priorityClass = "priority-high";
                                                        priorityMetaClass = "meta-high";
                                                    } else if (entry.priority === "Open") {
                                                        priorityClass = "priority-open";
                                                        priorityMetaClass = "meta-open";
                                                    }

                                                    var newCard = "<div class='ticket-card " + priorityClass + "'>" +
                                                        "<div class='ticket-header'>" + entry.nameOfApplicant + " <span>#" + entry.referenceNumber + "</span> <strong>Department:</strong> " + entry.departmentName + "</div>" +
                                                        "<div class='task-title'>Task Title <span class='" + priorityMetaClass + " meta-box'>" + entry.priority + "</span></div>" +
                                                        "<div class='task-desc'>" + entry.description + "</div>" +
                                                        "<div class='ticket-meta'>" +
                                                        /*  "<p><strong>Created Date:</strong> \
                                                        <input type='date' value='" + createDate + "' onchange=\"ticketUpdateData('" + entry.id + "', 'createdDate', this.value)\"/> \
                                                    </p>" + */

                                                        "<p><strong>Created Date:</strong> " + createDate + "</p>" +

                                                        "<p ><strong>Due Date:</strong> \
                        <input type='date' value='" + onlyDate + "' onchange=\"ticketUpdateData('" + entry.id + "', 'dueDate', this.value)\"/> \
                    </p>" +

                                                        //  Priority Dropdown
                                                        "<p><strong>Priority :</strong> \
	                        <select onchange=\"ticketUpdateData('" + entry.id + "', 'priority', this.value)\"> \
	                            <option " + (entry.priority == 'Low' ? 'selected' : '') + ">Low</option> \
	                            <option " + (entry.priority == 'Normal' ? 'selected' : '') + ">Normal</option> \
	                            <option " + (entry.priority == 'High' ? 'selected' : '') + ">High</option> \
	                        </select> \
	                    </p>" +

                                                        //  Ticket Status Dropdown
                                                        "<p><strong>Ticket Status :</strong> \
	                        <select onchange=\"ticketUpdateData('" + entry.id + "', 'ticketStatus', this.value)\"> \
	                            <option " + (entry.ticketStatus == 'Open' ? 'selected' : '') + ">Open</option> \
	                            <option " + (entry.ticketStatus == 'In Progress' ? 'selected' : '') + ">In Progress</option> \
	                            <option " + (entry.ticketStatus == 'Resolved' ? 'selected' : '') + ">Resolved</option> \
	                            <option " + (entry.ticketStatus == 'Closed' ? 'selected' : '') + ">Closed</option> \
	                        </select> \
	                    </p>" +

                                                        //  Assigned To Dropdown
                                                        "<p><strong>Assigned To :</strong> \
	                        <select onchange=\"ticketUpdateData('" + entry.id + "', 'assignedTo', this.value)\"> \
	                            <option value='' " + (!entry.assignedTo ? 'selected' : '') + ">Please Select</option> \
	                            <option " + (entry.assignedTo == 'Arjun' ? 'selected' : '') + ">Arjun</option> \
	                            <option " + (entry.assignedTo == 'Akhil' ? 'selected' : '') + ">Akhil</option> \
	                            <option " + (entry.assignedTo == 'Sahil' ? 'selected' : '') + ">Sahil</option> \
	                        </select> \
	                    </p>" +

                                                        "</div>" +
                                                        "</div>";

                                                    $("#dataTable").append(newCard);
                                                });
                                            }
                                        },
                                        error: function (xhr) {
                                            alert("Error fetching categories: " + xhr.responseText);
                                        }
                                    });
                                }


                                function ticketUpdateData(id, fieldName, data) {
                                    $.ajax({
                                        type: "POST",
                                        url: "${ticketUpdateDataURL}",
                                        data: {
                                            "<portlet:namespace/>id": id,
                                            "<portlet:namespace/>fieldName": fieldName,
                                            "<portlet:namespace/>data": data,
                                        },
                                        success: function (response) {
                                            alert("Category Updated Successfully!");
                                        },
                                        error: function (xhr) {
                                            alert("Error updating category: " + xhr.responseText);
                                        }
                                    });
                                }

                                function changeBackgroundColor(element, selectedValue) {
                                    // Find the parent task card
                                    var taskCard = element.closest('.task-card');


                                    // Select the relevant elements inside the task card
                                    var selectBox = taskCard.querySelector('.select-box');
                                    var statusBox = taskCard.querySelector('.status-dropdown');
                                    var assignedBox = taskCard.querySelector('.assigned-dropdown');
                                    var prioritySpan = taskCard.querySelector('.priority');

                                    // Reset previous background and classes
                                    taskCard.classList.remove("high", "low", "normal", "open");

                                    selectBox.style.backgroundColor = "";
                                    statusBox.style.backgroundColor = "";
                                    assignedBox.style.backgroundColor = "";
                                    prioritySpan.style.color = "";

                                    // Apply styles based on selected value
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


                            </Script>




                            <!-- <style>
* {
    box-sizing: border-box;
}

#dataTable {
    width: 100%;
    padding: 15px;
    box-sizing: border-box;
    overflow-x: hidden; /* Prevent horizontal scroll */
    background-color: #f8f9fa; /* Light background for better card pop */
}

.ticket-card {
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
    margin-bottom: 25px;
    border-left: 8px solid #ccc;
    background: linear-gradient(135deg, #f9f9f9 60%, #ffffff 100%);
    width: 100%;
    max-width: 100%; /* Ensures card stays within container */
    box-sizing: border-box;
}

.ticket-header {
    font-size: 18px;
    font-weight: 700;
    color: #333;
    margin-bottom: 12px;
}

.task-title {
    font-size: 16px;
    font-weight: 600;
    margin-bottom: 12px;
}

.task-desc {
    color: #555;
    margin-bottom: 15px;
    line-height: 1.5;
}

.ticket-meta {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
    word-break: break-word; /* Important to avoid overflow */
}

.ticket-meta p {
    margin: 0;
    font-size: 14px;
    color: #333;
}

/* Priority Colors */
.priority-low {
    border-left-color: #4CAF50;
    background: linear-gradient(135deg, #e8f5e9, #c8e6c9);
}

.priority-normal {
    border-left-color: #2196F3;
    background: linear-gradient(135deg, #e3f2fd, #bbdefb);
}

.priority-high {
    border-left-color: #F44336;
    background: linear-gradient(135deg, #ffebee, #ffcdd2);
}

.priority-open {
    border-left-color: #FF9800;
    background: linear-gradient(135deg, #fff3e0, #ffe0b2);
}

/* Meta Badge */
.meta-box {
    padding: 6px 12px;
    border-radius: 20px;
    color: #fff;
    font-size: 13px;
    font-weight: 600;
}

.meta-low {
    background-color: #4CAF50;
}

.meta-normal {
    background-color: #2196F3;
}

.meta-high {
    background-color: #F44336;
}

.meta-open {
    background-color: #FF9800;
}

.ticket-heading {
    text-align: center;
    background: linear-gradient(to right, #ff7e5f, #feb47b);
    color: #ffffff;
    padding: 15px;
    border-radius: 10px;
    font-size: 24px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
    margin-bottom: 20px;
    font-weight: bold;
}


//filter section

.filter-section {
  display: flex;
  align-items: flex-end;
  gap: 20px;
  padding: 20px;
  background-color: #fff;
  flex-wrap: nowrap;
  overflow-x: auto;  /* Mobile pe scroll mil jayega */
}

.filter-item {
  display: flex;
  flex-direction: column;
  min-width: 150px;
}

.filter-item label {
  font-weight: 600;
  font-size: 14px;
  margin-bottom: 5px;
}

.filter-item select, .filter-item button {
  padding: 8px 10px;
  border-radius: 6px;
  border: 1px solid #ccc;
  background-color: #f9f9f9;
  font-size: 14px;
  width: 100%;
  box-sizing: border-box;
}

.filter-item button {
  background-color: #007bff;
  color: #fff;
  border: none;
  cursor: pointer;
}

.filter-item button:hover {
  background-color: #0056b3;
}

</style> -->


                            <style>
                                .filter-container {
                                    display: flex;
                                    gap: 34px;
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
                                    width: 219px;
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

                                .date-selector:focus {
                                    border-color: #aaa;
                                }

                                .date-selector {
                                    border: none;
                                    padding: 1px 2px 1px 2px;
                                    width: 116px;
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
                                }

                                .due-date {
                                    display: flex;
                                    align-items: center;
                                }

                                .custom-dropdown {
                                    border: 1px solid #EFEFEF;
                                    margin-left: 5px;
                                }
                            </style>

                            <%} %>