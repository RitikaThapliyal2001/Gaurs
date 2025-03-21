<%@ include file="/init.jsp" %>
<%@ include file="/ticket-generation-popup.jsp" %>
<%@ include file="/ticket-admin-detail.jsp" %>
<portlet:resourceURL var="ticketGenerationAppUrl" id="/ticket/generation/app"></portlet:resourceURL>
<portlet:resourceURL var="ticketDetailGettingURL" id="/ticket/detail/getting"></portlet:resourceURL>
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
 <div class="table-wrapper">
<table border="1" id="dataTable">
	<thead>
        <tr>
            <th>S.no.</th>
        	<th>Applicant Name</th>
            <th>Department Name</th>
            <th>Reference Number</th>
            <th>Description</th>
            <th>Priority</th>
            <th>Ticket Status</th>
            <th>Assigned To</th>
            <th>Create Date</th>
            <th>Due Date</th>
        </tr>
    </thead>
	<tbody></tbody>
</table>
</div>

<Script>
$(document).ready(function() {
	 ticketDetailGetting();
});

function ticketDetailGetting(){
	debugger;
  $.ajax({
      type: "POST",
      url: "${ticketDetailGettingURL}",
      data: {
      },
      success: function(response) {
          var parsedData = JSON.parse(response);
          console.log("Parsed Data:", parsedData.jsonAray);

          $("#dataTable tbody").empty();
          var counter=1;
          var reversedArray = parsedData.jsonAray.reverse();
          $.each(reversedArray, function(index, entry) {
                   
                  var newRow = "<tr>" +
                      "<td>" + counter++ + "</td>" +
                      "<td>" + entry.nameOfApplicant + "</td>" +
                      "<td>" + entry.departmentName + "</td>" +
                      "<td>" + entry.referenceNumber + "</td>" +
                      "<td>" + entry.description + "</td>" +
                      "<td>" + entry.priority + "</td>" +
                      "<td>" + entry.ticketStatus + "</td>" +
                      "<td>" + entry.assignedTo + "</td>" +
                      "<td>" + entry.createDate + "</td>" +
                      "<td>" + entry.dueDate + "</td>" +
                      
                      "</tr>";

                  $("#dataTable tbody").append(newRow);
              
          });
      },
      error: function(xhr) {
          alert("Error fetching categories: " + xhr.responseText);
      }
  });
}
</Script>


<style>
.table-wrapper {
    width: 100%;
    overflow-x: auto;          /* Enable horizontal scroll */
    border: 1px solid #ccc;
    margin-top: 20px;
}

#dataTable {
    min-width: 1200px;         /* Adjust this width to fit ~5 columns */
    border-collapse: collapse;
    font-family: 'Segoe UI', sans-serif;
    box-shadow: 0 0 10px rgba(0,0,0,0.1);
}

#dataTable th, #dataTable td {
    padding: 12px 15px;
    text-align: left;
    border: 1px solid #ddd;
    white-space: nowrap;       /* Keep content in one line */
}

#dataTable thead {
    background-color: #4CAF50;
    color: white;
}

#dataTable tbody tr:nth-child(even) {
    background-color: #f9f9f9;
}

#dataTable tbody tr:nth-child(odd) {
    background-color: #ffffff;
}

#dataTable tbody tr:hover {
    background-color: #f1f1f1;
    cursor: pointer;
}

#dataTable th {
    background: linear-gradient(to right, #4CAF50, #45a049);
    color: #fff;
    text-transform: uppercase;
    letter-spacing: 1px;
}

#dataTable thead th {
    position: sticky;
    top: 0;
    background-color: #4CAF50;
}

</style>

<%} %>

