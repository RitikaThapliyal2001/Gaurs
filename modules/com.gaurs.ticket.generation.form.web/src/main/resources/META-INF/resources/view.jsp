<%@ include file="/init.jsp" %>
<%@ include file="/ticket-generation-popup.jsp" %>
<%@ include file="/ticket-admin-detail.jsp" %>
<portlet:resourceURL var="ticketGenerationAppUrl" id="/ticket/generation/app"></portlet:resourceURL>
<portlet:resourceURL var="ticketDetailGettingURL" id="/ticket/detail/getting"></portlet:resourceURL>
<portlet:resourceURL var="ticketUpdateDataURL" id="/ticket/update/Data"></portlet:resourceURL>
<portlet:resourceURL var="gettingDistinctCategory" id="/getting/distinct/Data"></portlet:resourceURL>
<portlet:resourceURL var="searchTicketsURL" id="/getting/search/Data"></portlet:resourceURL>
<% 
String friendlyURL = "";
if(themeDisplay.getLayout().getFriendlyURL().contains("/ticket-generation-page")){
	friendlyURL = "ticket-generation";
}
if(themeDisplay.getLayout().getFriendlyURL().contains("/ticket-admin-page")){
	friendlyURL = "ticket-admin";
}
%>
<%
if(friendlyURL.equals("ticket-generation")){
%>

<h2 align="center">Ticket Generation Form</h2>

<div class="form-container">
    <form id="ticketForm">
        <label for="appName">Name of the Applicant:</label>
        <input type="text" id="appName" name="appName" placeholder="Enter Name" required>

        <label for="departmentName">Department Name:</label>
        <input type="text" id="departmentName" name="departmentName" placeholder="Enter Department Name" required>

        <label for="description">Title / Description:</label>
        <textarea id="description" name="description" placeholder="Enter Title or Description" required></textarea>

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
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        label {
            font-weight: bold;
            color: #333;
        }
        input[type="text"], textarea {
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
function requestToTicket(){
	debugger;
	ticketGeneration();
}
function ticketGeneration(){
	debugger;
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
		  "<portlet:namespace/>applicantName":applicantName,
		  "<portlet:namespace/>departmentName": departmentName,
		  "<portlet:namespace/>description": description,
		  "<portlet:namespace/>referenceNumber": referenceNumber,
	    },
	    
	    success: function (data) {
	    	debugger;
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
	    error: function (data) {},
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

<div class="filter-section">
  <div class="filter-item">
    <label>User Name</label>
    <select id="userNameFilter" onfocus="gettingDistinctDepartment('nameOfApplicant')"></select>
  </div>

  <div class="filter-item">
    <label>Department</label>
    <select id="departmentFilter" onfocus="gettingDistinctDepartment('departmentName')"></select>
  </div>

  <div class="filter-item">
    <label>Priority</label>
    <select id="priorityFilter" onfocus="gettingDistinctDepartment('priority')"></select>
  </div>

  <div class="filter-item">
    <label>Ticket Status</label>
    <select id="statusFilter" onfocus="gettingDistinctDepartment('ticketStatus')"></select>
  </div>

  <div class="filter-item">
    <label>Assigned To</label>
    <select id="assignedToFilter" onfocus="gettingDistinctDepartment('assignedTo')"></select>
  </div>

  <div class="filter-item">
    <label>Ticket ID</label>
    <select id="ticketIdFilter" onfocus="gettingDistinctDepartment('referenceNumber')"></select>
  </div>

  <div class="filter-item">
    <button type="button" onclick="searchTickets()">Search</button>
  </div>
</div>


<Script>
$(document).ready(function() {
	 ticketDetailGetting();
});

 function ticketDetailGetting() {
	 debugger;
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
	            	$("#dataTable").append(`<h2 class="ticket-heading">🚫 No Ticket Details Available</h2>`);
	            } else {
	            	$("#dataTable").append(`<h2 class="ticket-heading">🎫 Ticket Details</h2>`);

	            $.each(reversedArray, function (index, entry) {
	            	if(entry.dueDate){
	            	var dateTimeString=entry.dueDate;
	            	var onlyDate = dateTimeString.substring(0, 10);
	            	}
	            	if(entry.createdDate){
	            	var dateTime=entry.createdDate;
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
	                    "<div class='ticket-header'>" + entry.nameOfApplicant + " <span>#"+ entry.referenceNumber +"</span> <strong>Department:</strong> " + entry.departmentName + "</div>" +
	                    "<div class='task-title'>Task Title <span class='" + priorityMetaClass + " meta-box'>" + entry.priority + "</span></div>" +
	                    "<div class='task-desc'>" + entry.description + "</div>" +
	                    "<div class='ticket-meta'>" +
	                    /*  "<p><strong>Created Date:</strong> \
                        <input type='date' value='" + createDate + "' onchange=\"ticketUpdateData('" + entry.id + "', 'createdDate', this.value)\"/> \
                    </p>" + */
                    
                    "<p><strong>Created Date:</strong> " + createDate + "</p>" +
	                   
	                    "<p><strong>Due Date:</strong> \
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

 const isLoaded = {};

 function gettingDistinctDepartment(fieldName) {
     debugger;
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
	            
	            var reversedArray = JSON.parse(response).reverse();
	            if (reversedArray.length === 0) {
	                // No data found case
	            	$("#dataTable").append(`<h2 class="ticket-heading">🚫 No Ticket Details Available</h2>`);
	            } else {
	            	$("#dataTable").append(`<h2 class="ticket-heading">🎫 Ticket Details</h2>`);

	            $.each(reversedArray, function (index, entry) {
	            	if(entry.dueDate){
	            	var dateTimeString=entry.dueDate;
	            	var onlyDate = dateTimeString.substring(0, 10);
	            	}
	            	if(entry.createdDate){
	            	var dateTime=entry.createdDate;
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
	                    "<div class='ticket-header'>" + entry.nameOfApplicant + " <span>#"+ entry.referenceNumber +"</span> <strong>Department:</strong> " + entry.departmentName + "</div>" +
	                    "<div class='task-title'>Task Title <span class='" + priorityMetaClass + " meta-box'>" + entry.priority + "</span></div>" +
	                    "<div class='task-desc'>" + entry.description + "</div>" +
	                    "<div class='ticket-meta'>" +
	                    /*  "<p><strong>Created Date:</strong> \
                        <input type='date' value='" + createDate + "' onchange=\"ticketUpdateData('" + entry.id + "', 'createdDate', this.value)\"/> \
                    </p>" + */
                    
                    "<p><strong>Created Date:</strong> " + createDate + "</p>" +
	                   
	                    "<p><strong>Due Date:</strong> \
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


 function ticketUpdateData(id,fieldName,data){
	 debugger;
	 $.ajax({
	        type: "POST",
	        url: "${ticketUpdateDataURL}",
	        data: {
	            "<portlet:namespace/>id": id,
	            "<portlet:namespace/>fieldName": fieldName,
	            "<portlet:namespace/>data": data,
	        },
	        success: function(response) {
	        	debugger;
	            alert("Category Updated Successfully!");
	        },
	        error: function(xhr) {
	            alert("Error updating category: " + xhr.responseText);
	        }
	    });
 }


</Script>


<div id="dataTable"></div>

<style>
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

</style>

<%} %>

