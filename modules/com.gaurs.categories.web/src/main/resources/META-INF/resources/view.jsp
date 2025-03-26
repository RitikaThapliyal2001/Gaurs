<%@ include file="/init.jsp" %>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<!-- <p>
    <b><liferay-ui:message key="comgaurscategoriesweb.caption"/></b>
</p> -->

<portlet:resourceURL var="addCategoryURL" id="/add/Category"></portlet:resourceURL>
<portlet:resourceURL var="categoryGettingURL" id="/category/Getting/URL"></portlet:resourceURL>
<portlet:resourceURL var="updateCategoryURL" id="/update/Category"></portlet:resourceURL>
<portlet:resourceURL var="deleteCategoryURL" id="/delete/Category"></portlet:resourceURL>

<div class="input-container">
    <div class="form-group">
        <label for="title">Category:</label>
        <input type="text" id="title" placeholder="Category Name" name="title">
        <span class="error-message" id="titleError"></span>
        <span class="error-message" id="errorCategory"></span>
    </div>

    <div class="form-group">
        <label for="description">Description:</label>
        <textarea id="description" placeholder="Description...." name="description"></textarea>
        <span class="error-message" id="descError"></span>
    </div>

    <button id="addButton" onClick="categoryAdd();">Add Category</button>
</div>


<table border="1" id="dataTable">
    <thead>
        <tr>
            <th>Sr. No.</th>
            <th>Category</th>
            <th>Description</th>
            <th>Total Projects</th>
            <th>Created Date</th>
            <th>Status</th>
            <th>Actions</th> 
        </tr>
    </thead>
    <tbody>
    </tbody>
</table>
<div id="editModal" style="display: none;">
    <div style="position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%);
                background: white; padding: 20px; border-radius: 5px; box-shadow: 0px 0px 10px rgba(0,0,0,0.2);">
        <h3>Edit Category</h3>

        <div class="form-group">
            <label for="editTitle">Category:</label>
            <input type="text" id="editTitle" name="editTitle">
            <span class="error-message" id="editTitleError"></span>  
        </div>

        <div class="form-group">
            <label for="editDescription">Description:</label>
            <textarea id="editDescription" name="editDescription"></textarea>
        </div>

        <div class="form-group">
            <label for="editStatus">Status:</label>
            <select id="editStatus" name="editStatus">
                <option value="Active">Active</option>
                <option value="Inactive">Inactive</option>
            </select>
        </div>

        <button id="saveEditButton" onClick="saveEditButton()">Save</button>
        <button onclick="closeModal()" style="background-color: red; color: white;">Cancel</button>
    </div>
</div>


<div id="deleteModal" style="display: none; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%);
                background: white; padding: 20px; border-radius: 5px; box-shadow: 0px 0px 10px rgba(0,0,0,0.2);">
    <h3>Are you sure you want to delete this category?</h3>
    <button id="confirmDeleteButton">Yes</button>
    <button id="cancelDeleteButton" style="background-color: red; color: white;">No</button>
</div>

<style>
/* General Styles */
body {
    font-family: Arial, sans-serif;
    background-color: #f8f9fa;
    margin: 20px;
}

/* Status Dropdown */
#editStatus {
    width: 100%;
    height: 40px;
    padding: 5px;
    font-size: 14px;
    border: 1px solid #ced4da;
    border-radius: 5px;
    background-color: white;
    cursor: pointer;
}

/* Input container */
.input-container {
    display: flex;
    align-items: flex-end;
    gap: 15px;
    flex-wrap: wrap;
    margin-bottom: 15px;
    background: white;
    padding: 10px;
    border-radius: 8px;
    box-shadow: 0px 2px 5px rgba(0, 0, 0, 0.1);
}

/* Each form-group alignment */
.form-group {
    display: flex;
    flex-direction: column;
    position: relative;
}

/* Inputs and textarea */
input, textarea {
    width: 600px;
    padding: 8px;
    border: 1px solid #ced4da;
    border-radius: 5px;
    font-size: 14px;
}

/* Textarea size */
textarea {
    height: 35px;
    resize: none;
}

/* Error message */
.error-message {
    display: none;
    color: red;
    font-size: 12px;
    margin-top: 3px;
    position: absolute;
    bottom: -20px;
    left: 0;
}

/* Button Styling */
button {
    height: 40px;
    background-color: #4CAF50;
    color: white;
    border: none;
    padding: 8px 16px;
    cursor: pointer;
    border-radius: 5px;
    font-size: 14px;
    align-self: center;
    margin-top: 5px;
}

button:hover {
    background-color: #45a049;
}

/* Table Styling */
table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0px 2px 5px rgba(0, 0, 0, 0.1);
}

th, td {
    border: 1px solid #ddd;
    padding: 12px;
    text-align: left;
}

th {
    background-color: #007bff;
    color: white;
    font-weight: bold;
    font-size: 14px;
}

tr:nth-child(even) {
    background-color: #f2f2f2;
}

/* Column Widths */
th:nth-child(1), td:nth-child(1) { /* Sr. No. */
    width: 8%;
    text-align: center;
}

th:nth-child(2), td:nth-child(2) { /* Category */
    width: 20%;
    word-wrap: break-word;
    white-space: normal;
    padding-right: 15px;
}

th:nth-child(3), td:nth-child(3) { /* Description */
    width: 40%;
    word-wrap: break-word;
    white-space: normal;
    padding-left: 15px;
}

th:nth-child(4), td:nth-child(4) { /* Created Date */
    width: 20%;
    text-align: center;
}

/* Actions Column Styling */
th:nth-child(5), td:nth-child(5) { /* Actions */
    width: 12%;
    text-align: center;
}

td:last-child {
    text-align: center;
    vertical-align: middle;
}

td:last-child div {
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 5px;
    flex-wrap: nowrap;
}

/* Edit & Delete Buttons */
button.edit-btn, button.delete-btn {
    padding: 6px 10px;
    font-size: 12px;
    min-width: 55px;
}

button.edit-btn {
    background-color: #28a745;
}

button.delete-btn {
    background-color: #dc3545;
}

button.edit-btn:hover {
    background-color: #218838;
}

button.delete-btn:hover {
    background-color: #c82333;
}

/* Modals */
#editModal, #deleteModal {
    display: none;
    position: fixed;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    background: white;
    padding: 15px;
    border-radius: 8px;
    box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.2);
    animation: fadeIn 0.3s ease-in-out;
}

@keyframes fadeIn {
    from { opacity: 0; transform: translate(-50%, -55%); }
    to { opacity: 1; transform: translate(-50%, -50%); }
}

/* Modal Content */
.modal-content {
    padding: 15px;
}

.cancel-btn {
    background-color: red;
    color: white;
}

/* Column Fixes */
#dataTable th:nth-child(4),
#dataTable td:nth-child(4) {
    width: 130px;
    min-width: 130px;
    max-width: 130px;
    text-align: center;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
}

#dataTable th:nth-child(6),
#dataTable td:nth-child(6) {
    text-align: center;
}

#dataTable th:nth-child(5),
#dataTable td:nth-child(5) {
    width: 130px;
    min-width: 130px;
    max-width: 130px;
    height: 50px;
    min-height: 50px;
    max-height: 50px;
    text-align: center;
    vertical-align: middle;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
}


</style>

<script>
var editingId = null;
var oldCategoryName = ""; 

function categoryAdd() {
    var title = $("#title").val().trim();
    var description = $("#description").val().trim();
    
    var isValid = true;
    $(".error-message").hide();

    if (title === "") {
        $("#titleError").text("Category is required").show();
        isValid = false;
    }

    if (description === "") {
        $("#descError").text("Description is required").show();
        isValid = false;
    }
    if (!isValid) {
        return; 
    }
    var isDuplicate = false;
    $("#dataTable tbody tr").each(function() {
        var existingTitle = $(this).find("td:eq(1)").text().trim();
        if (existingTitle.toLowerCase() === title.toLowerCase()) {
            isDuplicate = true;
            return false; 
        }
    });

    if (isDuplicate) {
    	$("#errorCategory").text("Category already exists!").show();
        return;
    }

    $.ajax({
        type: "POST",
        url: "${addCategoryURL}",
        data: {
            "<portlet:namespace/>title": title,
            "<portlet:namespace/>description": description,
        },
        success: function(response) {
            categoryGetting();
            $("#title").val("");
            $("#description").val("");
            $(".error-message").hide();
        },
        error: function(xhr) {
            alert("Error adding category: " + xhr.responseText);
        }
    });
}


$(document).ready(function() {
	 categoryGetting();
});

function categoryGetting() {
    $.ajax({
        type: "POST",
        url: "${categoryGettingURL}",
        data: {
            "<portlet:namespace/>title": "title",
        },
        success: function(response) {
            var parsedData = JSON.parse(response);
            console.log("Parsed Data:", parsedData.jsonAray);
           var reversedArray=parsedData.jsonAray.reverse();
            $("#dataTable tbody").empty();

            $.each(reversedArray, function(index, entry) {
                if (entry.category && entry.category.trim() !== "" && entry.description && entry.description.trim() !== "") {
                	var formattedDate = "";
                    if (entry.createdDate) {
                        var date = new Date(entry.createdDate);
                        var options = { day: '2-digit', month: 'short', year: 'numeric' };
                        formattedDate = date.toLocaleDateString('en-GB', options).replace(' ', ', ');
                    }
                	
                	var newRow = "<tr>" +
                    "<td>" + (index + 1) + "</td>" +  
                    "<td>" + entry.category + "</td>" +
                    "<td>" + entry.description + "</td>" +
                    "<td>" + entry.totalProjects + "</td>" +
                    "<td>" + formattedDate + "</td>" +
                    "<td>" + entry.projectStatus + "</td>" +
                    "<td><button onclick='editRow(this, " + entry.id + ")'>Edit</button> " +
                    "<button style='background-color: red; color: white;' onclick='deleteRow(this, " + entry.id + ")'>Delete</button></td>" +
                    "</tr>";

                    $("#dataTable tbody").append(newRow);
                }
            });
        },
        error: function(xhr) {
            alert("Error fetching categories: " + xhr.responseText);
        }
    });
}

function editRow(button, id) {
    var row = $(button).closest("tr");
    oldCategoryName = row.find("td:eq(1)").text().trim(); 
    var category = oldCategoryName;
    var description = row.find("td:eq(2)").text().trim();
    var editStatus = row.find("td:eq(5)").text().trim();

    $("#editTitle").val(category);
    $("#editDescription").val(description);
    $("#editStatus").val(editStatus);
    editingId = id;

    $("#editModal").show();
}

function closeModal() {
    $("#editModal").hide();
}

function saveEditButton () {
    var updatedCategory = $("#editTitle").val().trim();
    var updatedDescription = $("#editDescription").val().trim();
    var editStatus = $("#editStatus").val().trim();

    $.ajax({
        type: "POST",
        url: "${updateCategoryURL}",
        data: {
            "<portlet:namespace/>id": editingId,
            "<portlet:namespace/>category": updatedCategory,
            "<portlet:namespace/>description": updatedDescription,
            "<portlet:namespace/>oldCategory": oldCategoryName,
            "<portlet:namespace/>editStatus": editStatus
        },
        success: function (response) {
        	debugger;
            var jsonResponse = JSON.parse(response);
            
            if (jsonResponse.success) {
            	debugger;
                var row = $("#dataTable").find("button[onclick*='" + editingId + "']").closest("tr");
                row.find("td:eq(1)").text(updatedCategory);
                row.find("td:eq(2)").text(updatedDescription);
                row.find("td:eq(5)").text(editStatus);

                closeModal();
            } else {
            	 $("#editTitleError").text("Category already exists!").show();
            }
        },
        error: function (xhr) {
            alert("Error updating category: " + xhr.responseText);
        }
    });
}




var deleteId = null; 
var deleteRowReference = null; 

function deleteRow(button, id) {
    deleteId = id;
    deleteRowReference = $(button).closest("tr");
    $("#deleteModal").show();
}

$("#cancelDeleteButton").click(function() {
    $("#deleteModal").hide();
});


$("#confirmDeleteButton").click(function() {
    if (deleteId === null || deleteRowReference === null) return;

    var categoryName = deleteRowReference.find("td:nth-child(2)").text().trim(); 

    $.ajax({
        type: "POST",
        url: "${deleteCategoryURL}",
        data: {
            "<portlet:namespace/>id": deleteId,
            "<portlet:namespace/>categoryName": categoryName
        },
        success: function(response) {
            console.log("Category and folder deleted successfully, ID:", deleteId);
            deleteRowReference.fadeOut(300, function() {
                $(this).remove();
                updateSerialNumbers(); 
            });

            $("#deleteModal").hide();
            deleteId = null;
            deleteRowReference = null;
        },
        error: function(xhr) {
            alert("Error deleting category: " + xhr.responseText);
        }
    });
});


function updateSerialNumbers() {
    $("#dataTable tbody tr").each(function(index) {
        $(this).find("td:first").text(index + 1); 
    });
}


</script>
