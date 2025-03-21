<%@ include file="/init.jsp" %>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<p>
    <b><liferay-ui:message key="comgaurscategoriesweb.caption"/></b>
</p>

<portlet:resourceURL var="addCategoryURL" id="/add/Category"></portlet:resourceURL>
<portlet:resourceURL var="categoryGettingURL" id="/category/Getting/URL"></portlet:resourceURL>
<portlet:resourceURL var="updateCategoryURL" id="/update/Category"></portlet:resourceURL>

<div class="input-container">
    <label for="title">Category:</label>
    <input type="text" id="title" name="title">

    <label for="description">Description:</label>
    <textarea id="description" name="description"></textarea>

    <button id="addButton" onClick="categoryAdd();">Add Category</button>
</div>

<table border="1" id="dataTable">
    <thead>
        <tr>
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
        <button onclick="closeModal()">Cancel</button>
    </div>
</div>

<style>
    .input-container {
        display: flex;
        align-items: center;
        gap: 10px;
        margin-bottom: 10px;
        flex-wrap: wrap;
    }
    input, textarea {
        padding: 5px;
        width: 250px;
    }
    textarea {
        height: 40px;
        resize: none;
    }
    button {
        padding: 6px 12px;
        background-color: #007bff;
        color: white;
        border: none;
        cursor: pointer;
    }
    button:hover {
        background-color: #0056b3;
    }
    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 10px;
    }
    th, td {
        border: 1px solid black;
        padding: 8px;
        text-align: left;
    }
    th {
        background-color: #f2f2f2;
    }
</style>

<script>
var editingId = null; // ID store karne ke liye

function categoryAdd() {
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
            alert("Category Added Successfully!");
            categoryGetting(); // Table refresh karein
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

            $("#dataTable tbody").empty();

            $.each(parsedData.jsonAray, function(index, entry) {
                if (entry.category && entry.category.trim() !== "" && entry.description && entry.description.trim() !== "") {
                    var newRow = "<tr>" +
                        "<td>" + entry.category + "</td>" +
                        "<td>" + entry.description + "</td>" +
                        "<td><button onclick='editRow(this, \"" + entry.id + "\")'>Edit</button> " +
                        "<button onclick='deleteRow(\"" + entry.id + "\")'>Delete</button></td>" +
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

// 🟢 Edit Button Click Par Modal Open
function editRow(button, id) {
	debugger;
    var row = $(button).closest("tr");
    var category = row.find("td:eq(0)").text().trim();
    var description = row.find("td:eq(1)").text().trim();

    $("#editTitle").val(category);
    $("#editDescription").val(description);
    editingId = id;

    $("#editModal").show();
}

function closeModal() {
    $("#editModal").hide();
}

// 🟢 Save Button Click Par Update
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
            alert("Category Updated Successfully!");

            // 🟢 Table me update karna (jo row edit ho rahi thi usko update karo)
            var row = $("#dataTable").find("button[onclick*='" + editingId + "']").closest("tr");
            row.find("td:eq(0)").text(updatedCategory); // Category update
            row.find("td:eq(1)").text(updatedDescription); // Description update
            
            closeModal(); // Modal band karo
        },
        error: function(xhr) {
            alert("Error updating category: " + xhr.responseText);
        }
    });
});
function deleteRow(id) {
    if (!confirm("Are you sure you want to delete this category?")) {
        return; // Agar user cancel kare toh kuch mat karo
    }

    $.ajax({
        type: "POST",
        url: "${deleteCategoryURL}", // Ensure this URL is defined in your JSP
        data: {
            "<portlet:namespace/>id": id
        },
        success: function(response) {
            alert("Category Deleted Successfully!");

            // ✅ Frontend se bhi row remove karna
            $("#dataTable").find("button[onclick*='" + id + "']").closest("tr").remove();
        },
        error: function(xhr) {
            alert("Error deleting category: " + xhr.responseText);
        }
    });
}

</script>
