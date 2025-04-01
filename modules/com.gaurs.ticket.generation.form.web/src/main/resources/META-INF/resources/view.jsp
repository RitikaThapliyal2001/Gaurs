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
                                                <select id="userNameFilter" onchange="searchTickets();"></select>
                                            </div>

                                            <div class="filter-group">
                                                <label for="departmentFilter">Department</label>
                                                <select id="departmentFilter" onchange="searchTickets();"></select>
                                            </div>

                                            <div class="filter-group">
                                                <label for="priorityFilter">Priority</label>
                                                <select id="priorityFilter" onchange="searchTickets();"></select>
                                            </div>

                                            <div class="filter-group">
                                                <label for="statusFilter">Ticket Status</label>
                                                <select id="statusFilter" onchange="searchTickets();"></select>
                                            </div>

                                            <div class="filter-group">
                                                <label for="assignedToFilter">Assigned To</label>
                                                <select id="assignedToFilter" onchange="searchTickets();"></select>
                                            </div>

                                            <div class="filter-group">
                                                <label for="ticketIdFilter">Ticket ID</label>
                                                <select id="ticketIdFilter" onchange="searchTickets();"></select>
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
                                	populateFilters();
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
                                            	$("#dataTable").append(`<div class="recent-ticket-list text-center">
                                                        <svg width="400" height="560" viewBox="0 0 123 104" fill="none"
                                                            xmlns="http://www.w3.org/2000/svg">
                                                            <path
                                                                d="M2.99976 18.68H6.28976V10.53C6.29302 9.74786 6.60161 8.99792 7.14976 8.44C7.70938 7.87967 8.46785 7.56334 9.25976 7.56H12.4898V3C12.4898 2.20435 12.8058 1.44129 13.3684 0.87868C13.9311 0.31607 14.6941 0 15.4898 0L51.7098 0C52.5054 0 53.2685 0.31607 53.8311 0.87868C54.3937 1.44129 54.7098 2.20435 54.7098 3V7.56H102.87C103.657 7.56331 104.411 7.87577 104.97 8.43C105.524 8.98878 105.836 9.74298 105.84 10.53V18.67H109.18C109.975 18.67 110.738 18.9861 111.301 19.5487C111.864 20.1113 112.18 20.8744 112.18 21.67C112.175 21.8646 112.155 22.0585 112.12 22.25L108.93 45.69C112.884 48.347 116.185 51.866 118.584 55.9823C120.983 60.0987 122.418 64.7053 122.78 69.4558C123.142 74.2064 122.423 78.9772 120.676 83.4098C118.929 87.8424 116.2 91.8213 112.695 95.0473C109.189 98.2734 104.997 100.663 100.435 102.036C95.8726 103.409 91.0585 103.73 86.3544 102.974C81.6503 102.219 77.1786 100.407 73.2755 97.6751C69.3724 94.9429 66.1395 91.3615 63.8198 87.2H13.9998C13.0009 87.2011 12.0118 87.0039 11.0898 86.62C10.1534 86.247 9.29782 85.697 8.56976 85C7.8649 84.2944 7.29248 83.4679 6.87976 82.56C6.45091 81.6379 6.17723 80.6513 6.06976 79.64L-0.000236336 22C-0.0843257 21.2098 0.148534 20.4185 0.647235 19.7998C1.14594 19.1812 1.86973 18.7856 2.65976 18.7H2.96976L2.99976 18.68ZM98.3898 58.31H98.2298L94.1498 62.39L91.3498 65.19L84.4798 58.31C84.1811 58.0198 83.7812 57.8575 83.3648 57.8575C82.9484 57.8575 82.5484 58.0198 82.2498 58.31L77.9298 62.63C77.6379 62.9257 77.4742 63.3245 77.4742 63.74C77.4742 64.1555 77.6379 64.5543 77.9298 64.85L84.8098 71.73L77.9298 78.6C77.6372 78.8974 77.4733 79.2978 77.4733 79.715C77.4733 80.1322 77.6372 80.5326 77.9298 80.83L82.2598 85.15C82.5555 85.4419 82.9543 85.6056 83.3698 85.6056C83.7853 85.6056 84.1841 85.4419 84.4798 85.15L91.3498 78.27L93.2598 80.18L97.4898 84.41L98.2298 85.15C98.5255 85.4419 98.9242 85.6056 99.3398 85.6056C99.7553 85.6056 100.154 85.4419 100.45 85.15L104.78 81C105.044 80.7295 105.204 80.3734 105.23 79.9958C105.255 79.6182 105.145 79.2438 104.92 78.94H104.78L100.7 74.86L97.8998 72.07L99.8098 70L104 65.74L104.74 65C105.032 64.7043 105.195 64.3055 105.195 63.89C105.195 63.4745 105.032 63.0757 104.74 62.78L100.41 58.45C100.139 58.1853 99.7832 58.0258 99.4056 58.0001C99.028 57.9745 98.6536 58.0843 98.3498 58.31H98.3898ZM103.29 42.7L105.74 24.64H6.26976L11.9998 79C12.0357 79.3445 12.1234 79.6816 12.2598 80C12.3856 80.2887 12.5616 80.5528 12.7798 80.78C12.9423 80.939 13.132 81.0677 13.3398 81.16C13.5378 81.2347 13.7481 81.272 13.9598 81.27H61.2598C59.4864 75.5644 59.3708 69.4724 60.9262 63.7036C62.4816 57.9348 65.6442 52.7267 70.0454 48.686C74.4466 44.6452 79.9054 41.9382 85.7858 40.8802C91.6661 39.8222 97.7261 40.4567 103.26 42.71L103.29 42.7ZM12.2298 13.51V18.66L99.8698 17.73V13.51H51.7098C50.9141 13.51 50.1511 13.1939 49.5884 12.6313C49.0258 12.0687 48.7098 11.3056 48.7098 10.51V6H18.4298V10.59C18.4298 11.3856 18.1137 12.1487 17.5511 12.7113C16.9885 13.2739 16.2254 13.59 15.4298 13.59L12.2298 13.51Z"
                                                                fill="#EFEFEF"></path>
                                                        </svg>
                                                        <p class="recent-heading">No Tickets Data found</p>
                                                    </div>`); 
                                            } else {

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
                                                        "<span class='task-title'>Task Title</span>" +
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

                                function populateFilters() {
                            	    debugger;

                            	    $.ajax({
                            	        type: "POST",
                            	        url: "${gettingDistinctCategory}",  
                            	        success: function (data) {
                            	        	debugger;
                            	            let response = jQuery.parseJSON(data);
                            	            let distinctData = response.data;  

                            	            // Dropdown Mapping
                            	            let fieldToSelectId = {
                            	                "departmentName": "departmentFilter",
                            	                "priority": "priorityFilter",
                            	                "ticketStatus": "statusFilter",
                            	                "assignedTo": "assignedToFilter",
                            	                "referenceNumber": "ticketIdFilter",
                            	                "nameOfApplicant": "userNameFilter"
                            	            };

                            	            // Loop through each field and populate the respective dropdown
                            	            $.each(fieldToSelectId, function (fieldName, selectId) {
                            	                let $select = $("#" + selectId);
                            	                $select.empty().append("<option value=''>Please Select</option>");

                            	                if (distinctData[fieldName]) {
                            	                    $.each(distinctData[fieldName], function (index, value) {
                            	                        $select.append("<option value='" + value.trim() + "'>" + value.trim() + "</option>");
                            	                    });
                            	                }
                            	            });

                            	            console.log("Filters populated successfully!");
                            	        },
                            	        error: function () {
                            	            console.log("Error fetching distinct values.");
                            	        }
                            	    });
                            	}
                                function searchTickets() {
                                	debugger;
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
                                        	debugger;
                                            var parsedData = JSON.parse(response);
                                            console.log("Parsed Data:", parsedData.jsonAray);

                                            $("#dataTable").empty();

                                            var reversedArray = parsedData.reverse();

                                            if (reversedArray.length === 0) {
                                                // No data found case
                                                /*   $("#dataTable").append(`<h2 class="ticket-heading">🚫 No Ticket Details Available</h2>`); */
                                            	$("#dataTable").append(`<div class="recent-ticket-list text-center">
                                                        <svg width="400" height="560" viewBox="0 0 123 104" fill="none"
                                                            xmlns="http://www.w3.org/2000/svg">
                                                            <path
                                                                d="M2.99976 18.68H6.28976V10.53C6.29302 9.74786 6.60161 8.99792 7.14976 8.44C7.70938 7.87967 8.46785 7.56334 9.25976 7.56H12.4898V3C12.4898 2.20435 12.8058 1.44129 13.3684 0.87868C13.9311 0.31607 14.6941 0 15.4898 0L51.7098 0C52.5054 0 53.2685 0.31607 53.8311 0.87868C54.3937 1.44129 54.7098 2.20435 54.7098 3V7.56H102.87C103.657 7.56331 104.411 7.87577 104.97 8.43C105.524 8.98878 105.836 9.74298 105.84 10.53V18.67H109.18C109.975 18.67 110.738 18.9861 111.301 19.5487C111.864 20.1113 112.18 20.8744 112.18 21.67C112.175 21.8646 112.155 22.0585 112.12 22.25L108.93 45.69C112.884 48.347 116.185 51.866 118.584 55.9823C120.983 60.0987 122.418 64.7053 122.78 69.4558C123.142 74.2064 122.423 78.9772 120.676 83.4098C118.929 87.8424 116.2 91.8213 112.695 95.0473C109.189 98.2734 104.997 100.663 100.435 102.036C95.8726 103.409 91.0585 103.73 86.3544 102.974C81.6503 102.219 77.1786 100.407 73.2755 97.6751C69.3724 94.9429 66.1395 91.3615 63.8198 87.2H13.9998C13.0009 87.2011 12.0118 87.0039 11.0898 86.62C10.1534 86.247 9.29782 85.697 8.56976 85C7.8649 84.2944 7.29248 83.4679 6.87976 82.56C6.45091 81.6379 6.17723 80.6513 6.06976 79.64L-0.000236336 22C-0.0843257 21.2098 0.148534 20.4185 0.647235 19.7998C1.14594 19.1812 1.86973 18.7856 2.65976 18.7H2.96976L2.99976 18.68ZM98.3898 58.31H98.2298L94.1498 62.39L91.3498 65.19L84.4798 58.31C84.1811 58.0198 83.7812 57.8575 83.3648 57.8575C82.9484 57.8575 82.5484 58.0198 82.2498 58.31L77.9298 62.63C77.6379 62.9257 77.4742 63.3245 77.4742 63.74C77.4742 64.1555 77.6379 64.5543 77.9298 64.85L84.8098 71.73L77.9298 78.6C77.6372 78.8974 77.4733 79.2978 77.4733 79.715C77.4733 80.1322 77.6372 80.5326 77.9298 80.83L82.2598 85.15C82.5555 85.4419 82.9543 85.6056 83.3698 85.6056C83.7853 85.6056 84.1841 85.4419 84.4798 85.15L91.3498 78.27L93.2598 80.18L97.4898 84.41L98.2298 85.15C98.5255 85.4419 98.9242 85.6056 99.3398 85.6056C99.7553 85.6056 100.154 85.4419 100.45 85.15L104.78 81C105.044 80.7295 105.204 80.3734 105.23 79.9958C105.255 79.6182 105.145 79.2438 104.92 78.94H104.78L100.7 74.86L97.8998 72.07L99.8098 70L104 65.74L104.74 65C105.032 64.7043 105.195 64.3055 105.195 63.89C105.195 63.4745 105.032 63.0757 104.74 62.78L100.41 58.45C100.139 58.1853 99.7832 58.0258 99.4056 58.0001C99.028 57.9745 98.6536 58.0843 98.3498 58.31H98.3898ZM103.29 42.7L105.74 24.64H6.26976L11.9998 79C12.0357 79.3445 12.1234 79.6816 12.2598 80C12.3856 80.2887 12.5616 80.5528 12.7798 80.78C12.9423 80.939 13.132 81.0677 13.3398 81.16C13.5378 81.2347 13.7481 81.272 13.9598 81.27H61.2598C59.4864 75.5644 59.3708 69.4724 60.9262 63.7036C62.4816 57.9348 65.6442 52.7267 70.0454 48.686C74.4466 44.6452 79.9054 41.9382 85.7858 40.8802C91.6661 39.8222 97.7261 40.4567 103.26 42.71L103.29 42.7ZM12.2298 13.51V18.66L99.8698 17.73V13.51H51.7098C50.9141 13.51 50.1511 13.1939 49.5884 12.6313C49.0258 12.0687 48.7098 11.3056 48.7098 10.51V6H18.4298V10.59C18.4298 11.3856 18.1137 12.1487 17.5511 12.7113C16.9885 13.2739 16.2254 13.59 15.4298 13.59L12.2298 13.51Z"
                                                                fill="#EFEFEF"></path>
                                                        </svg>
                                                        <p class="recent-heading">No matching tickets found</p>
                                                    </div>`); 
                                            } else {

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
                                                        "<span class='task-title'>Task Title</span>" +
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
                               /*      var prioritySpan = taskCard.querySelector('.priority'); */

                                    // Reset previous background and classes
                                    taskCard.classList.remove("high", "low", "normal", "open");

                                    selectBox.style.backgroundColor = "";
                                    statusBox.style.backgroundColor = "";
                                    assignedBox.style.backgroundColor = "";
                              /*       prioritySpan.style.color = ""; */

                                    // Apply styles based on selected value
                                    if (selectedValue === "High") {
                                        selectBox.style.backgroundColor = "#FF8585";
                                        statusBox.style.backgroundColor = "#FF8585";
                                        assignedBox.style.backgroundColor = "#FF8585";
                                        selectBox.style.color = "#fff";
                                        statusBox.style.color = "#fff";
                                        assignedBox.style.color = "#fff";
                                        taskCard.classList.add("high");
                                      /*   prioritySpan.style.color = "#FF8585"; */
                                    } else if (selectedValue === "Low") {
                                        selectBox.style.backgroundColor = "#73BD1B";
                                        statusBox.style.backgroundColor = "#73BD1B";
                                        assignedBox.style.backgroundColor = "#73BD1B";
                                        selectBox.style.color = "#fff";
                                        statusBox.style.color = "#fff";
                                        assignedBox.style.color = "#fff";
                                        taskCard.classList.add("low");
                                      /*   prioritySpan.style.color = "#73BD1B"; */
                                    } else if (selectedValue === "Normal") {
                                        selectBox.style.backgroundColor = "#E1EAF9";
                                        statusBox.style.backgroundColor = "#E1EAF9";
                                        assignedBox.style.backgroundColor = "#E1EAF9";
                                        selectBox.style.color = "#000000";
                                        statusBox.style.color = "#000000";
                                        assignedBox.style.color = "#000000";
                                        taskCard.classList.add("normal");
                                      /*   prioritySpan.style.color = "#E1EAF9"; */
                                    } else if (selectedValue === "Open") {
                                        selectBox.style.backgroundColor = "#00BAFF";
                                        statusBox.style.backgroundColor = "#00BAFF";
                                        assignedBox.style.backgroundColor = "#00BAFF";
                                        selectBox.style.color = "#fff";
                                        statusBox.style.color = "#fff";
                                        assignedBox.style.color = "#fff";
                                        taskCard.classList.add("open");
                                        /* prioritySpan.style.color = "#00BAFF"; */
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
                                    flex-wrap:wrap;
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
                                 .recent-ticket-list{
									 text-align: center;
									padding: 98px 40px;
								 }
                            </style>

                            <%} %>