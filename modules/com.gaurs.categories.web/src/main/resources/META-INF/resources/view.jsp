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
    <label for="title">Category:</label>
    <input type="text" id="title" placeholder="Category Name" name="title">
    <label for="description">Description:</label>
    <textarea id="description" placeholder="Description...." name="description"></textarea>

    <button id="addButton" onClick="categoryAdd();">Add Category</button>
</div>

<table border="1" id="dataTable">
    <thead>
        <tr>
            <th>Sr. No.</th>  <%-- Added Serial Number Column --%>
            <th>Category</th>
            <th>Description</th>
            <th>Actions</th> 
        </tr>
    </thead>
    <tbody>
    </tbody>
</table>


<!-- Edit Modal -->
<div id="editModal" style="display: none;">
    <div style="position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%);
                background: white; padding: 20px; border-radius: 5px; box-shadow: 0px 0px 10px rgba(0,0,0,0.2);">
        <h3>Edit Category</h3>
        <label for="editTitle">Category:</label>
        <input type="text" id="editTitle" name="editTitle">

        <label for="editDescription">Description:</label>
        <textarea id="editDescription" name="editDescription"></textarea>

        <button id="saveEditButton">Save</button>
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

.input-container {
    display: flex;
    align-items: center;
    gap: 15px;
    flex-wrap: wrap;
    margin-bottom: 15px;
    background: white;
    padding: 15px;
    border-radius: 8px;
    box-shadow: 0px 2px 5px rgba(0, 0, 0, 0.1);
}

input, textarea {
    padding: 8px;
    width: 250px;
    border: 1px solid #ced4da;
    border-radius: 5px;
    font-size: 14px;
}

textarea {
    height: 40px;
    resize: none;
}

button {
    background-color: #4CAF50;
    color: white;
    border: none;
    padding: 10px 20px;
    border-radius: 5px;
    cursor: pointer;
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
}

tr:nth-child(even) {
    background-color: #f2f2f2;
}

/* Column Widths */
th:nth-child(1), td:nth-child(1) { /* Sr. No. */
    width: 10%;
    text-align: center;
}

th:nth-child(2), td:nth-child(2) { /* Category */
    width: 20%;
    word-wrap: break-word;
    white-space: normal;
}

th:nth-child(3), td:nth-child(3) { /* Description */
    width: 50%;
    word-wrap: break-word;
    white-space: normal;
}

th:nth-child(4), td:nth-child(4) { /* Actions */
    width: 20%;
    text-align: center;
}

/* Edit & Delete Buttons */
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
    padding: 20px;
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
    padding: 20px;
}

.cancel-btn {
    background-color: red;
    color: white;
}

</style>

<script>
var editingId = null; 

function categoryAdd() {
	debugger;
    var title = $("#title").val();
    var description = $("#description").val(); 
    if (title.trim() === "" || description.trim() === "") {
        alert("Please fill both fields.");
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
        	debugger;
        	 var newRow = "<tr>" +
             "<td>" + ($("#dataTable tbody tr").length + 1) + "</td>" + // Sr. No.
             "<td>" + title + "</td>" +  // Category
             "<td>" + description + "</td>" +  // Description
             "<td>" +
             "<button onclick='editRow(this)'>Edit</button> " +
             "<button style='background-color: #ffcccc; color: black;' onclick='deleteRow(this)'>Delete</button>" +
             "</td>" +
             "</tr>";

         $("#dataTable tbody").append(newRow);
            $("#title").val("");
            $("#description").val("");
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
                    var newRow = "<tr>" +
                        "<td>" + (index + 1) + "</td>" +  // Serial Number
                        "<td>" + entry.category + "</td>" +
                        "<td>" + entry.description + "</td>" +
                        "<td><button onclick='editRow(this, \"" + entry.id + "\")'>Edit</button> " +
                        "<button style='background-color: red; color: white;' onclick='deleteRow(\"" + entry.id + "\", this)'>Delete</button></td>" +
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
    debugger;
    var row = $(button).closest("tr");
    var category = row.find("td:eq(1)").text().trim(); // Updated Index
    var description = row.find("td:eq(2)").text().trim(); // Updated Index

    $("#editTitle").val(category);
    $("#editDescription").val(description);
    editingId = id;

    $("#editModal").show();
}


function closeModal() {
    $("#editModal").hide();
}

$("#saveEditButton").click(function() {
    var updatedCategory = $("#editTitle").val();
    var updatedDescription = $("#editDescription").val();

    if (updatedCategory.trim() === "" || updatedDescription.trim() === "") {
        alert("Please fill both fields.");
        return;
    }

    $.ajax({
        type: "POST",
        url: "${updateCategoryURL}",
        data: {
            "<portlet:namespace/>id": editingId,
            "<portlet:namespace/>category": updatedCategory,
            "<portlet:namespace/>description": updatedDescription,
        },
        success: function(response) {
            var row = $("#dataTable").find("button[onclick*='" + editingId + "']").closest("tr");
            row.find("td:eq(1)").text(updatedCategory); 
            row.find("td:eq(2)").text(updatedDescription);
            
            closeModal(); 
        },
        error: function(xhr) {
            alert("Error updating category: " + xhr.responseText);
        }
    });
});

var deleteId = null; 
var deleteRowReference = null; 

function deleteRow(id, button) {
    deleteId = id;
    deleteRowReference = $(button).closest("tr");
    $("#deleteModal").show();
}

$("#cancelDeleteButton").click(function() {
    $("#deleteModal").hide();
});


$("#confirmDeleteButton").click(function() {
    if (deleteId === null || deleteRowReference === null) return;

    $.ajax({
        type: "POST",
        url: "${deleteCategoryURL}",
        data: {
            "<portlet:namespace/>id": deleteId
        },
        success: function(response) {
            console.log("Category deleted successfully, ID:", deleteId);

            deleteRowReference.fadeOut(300, function() {
                $(this).remove();
                updateSerialNumbers();  // Updating serial numbers after deletion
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
        $(this).find("td:first").text(index + 1); // Updating serial number
    });
}


</script>
