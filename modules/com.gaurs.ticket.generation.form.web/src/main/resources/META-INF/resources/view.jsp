<%@ include file="/init.jsp" %>
<%@ include file="/ticket-generation-popup.jsp" %>
<portlet:resourceURL var="ticketGenerationAppUrl" id="/ticket/generation/app"></portlet:resourceURL>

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