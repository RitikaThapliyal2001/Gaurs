<%@ include file="/init.jsp" %>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<portlet:resourceURL var="addCategoryURL" id="/add/Category"></portlet:resourceURL>
<portlet:resourceURL var="categoryGettingURL" id="/category/Getting/URL"></portlet:resourceURL>
<portlet:resourceURL var="updateCategoryURL" id="/update/Category"></portlet:resourceURL>
<portlet:resourceURL var="deleteCategoryURL" id="/delete/Category"></portlet:resourceURL>
<!-- DataTables CSS -->
<link rel="stylesheet" href="https://cdn.datatables.net/2.2.2/css/dataTables.dataTables.css">
<!-- DataTables CDN -->
<script src="https://cdn.datatables.net/2.2.2/js/dataTables.js"></script>
<section class="project-category">
	<div class="form-content">
		<div class="container">
			<div class="row">
				<div class="col-md-4">
					<div class="form-group">
						<label for="first-name">Category</label> 
						<input type="text" class="form-control" id="title" name="title" placeholder="Category">
						<span class="error-text" id="titleError"></span>
	        			<span class="error-text" id="errorCategory"></span>
					</div>
				</div>
				<div class="col-md-4">
					<div class="form-group">
						<label for="first-name">Description</label> 
						<input type="text" class="form-control" id="description" name="description" placeholder="Description...">
						<!-- <textarea class="form-control" id="description" name="description" placeholder="Description..."></textarea> -->
						<span class="error-text" id="descError"></span>
					</div>
				</div>
				<div class="col-md-4">
					<div class="form-group  mt-2 pt-2">
						<button class="submit-btn" id="addButton"
						onclick="categoryAdd()">Add Category</button>
					</div>
				</div>
			</div>
		</div>
	</div>
	<div class="user-table data-table-box">
		<table id="dataTable" class="dt-table display">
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
	        <tbody id="dataTableList">
				<!-- Dynamic content goes here -->
			</tbody>
	    </table>
	</div>
</section>
<!-- Delete modal -->
<div class="modal fade" id="editModal" tabindex="-1" aria-labelledby="editModalLabel" aria-hidden="true" style="display: none;">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<img src="<%=themeDisplay.getCompanyLogo() %>" alt="Logo" height="48" width="120">
				<button type="button" class="close" data-dismiss="modal"
					aria-label="Close">
					<span aria-hidden="true">&times;</span>
				</button>
			</div>
			<div class="modal-body">
				<div class="row">
					<div class="col-md-12">
						<div class="form-group">
							<label for="edit-first-name">Category</label>
							<input type="text" class="form-control" placeholder="Category" id="editTitle" name="editTitle">
						</div>
					</div>
					<div class="col-md-12">
						<div class="form-group">
							<label for="edit-first-name">Description</label>
							<textarea class="form-control" id="editDescription" name="description" placeholder="Description..."></textarea>
						</div>
					</div>
					<div class="col-md-12">
		             <div class="form-group"><label for="consultant">Status</label>
			              <div class="select-wrapper">
			              	<select class="form-control select2" id="editStatus" name="editStatus">
								<option selected disabled>Select Status</option>
								<option value="Active">Active</option>
                            	<option value="Inactive">Inactive</option>
							</select>  
			              </div> 
	             	</div>
	            </div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn close-btn hidePopup" data-bs-dismiss="modal">Cancel</button>
				<button type="button" class="btn update-btn hidePopup" onclick="saveEditButton()">Update</button>
			</div>
		</div>
	</div>
</div>
<!-- Delete modal -->
<div class="modal fade" id="deleteModal" tabindex="-1" aria-labelledby="deleteUserModalLabel" aria-hidden="true" style="display: none;">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<img src="<%=themeDisplay.getCompanyLogo() %>" alt="Logo" height="48" width="120">
				<button type="button" class="close" data-dismiss="modal"
					aria-label="Close">
					<span aria-hidden="true">&times;</span>
				</button>
			</div>
			<div class="modal-body">
				<div class="form-content">
					<div class="row">
						<div class="col-md-12">
							 <h3>Confirm Deletion</h3>
						</div>
						<div class="col-md-12">
							 <p>Are you sure you want to delete this category? All projects within it will also be deleted. This action cannot be undone.</p>
						</div>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn close-btn hidePopup" data-bs-dismiss="modal">Cancel</button>
				<button type="button" class="btn update-btn hidePopup" id="confirmDeleteButton">Delete</button>
			</div>
		</div>
	</div>
</div>

<div id="editModal" class="dt-modal-overlay">
    <div class="dt-modal-dialog">
        <div class="dt-modal-content">
            <div class="dt-modal-image-section">
                <img src="/documents/d/guest/8801957" class="dt-modal-image" alt="Edit">
            </div>
            <div class="dt-modal-content-section">
                <div class="dt-modal-header">
                    <h3 class="dt-modal-title">Edit Category</h3>
                </div>
                <div class="dt-modal-body">
                    <div class="dt-modal-form-group">
                        <label for="editTitle">Category:</label>
                        <input type="text" id="editTitle" name="editTitle">
                        <span class="dt-error-message" id="editTitleError"></span>
                    </div>
                    <div class="dt-modal-form-group">
                        <label for="editDescription">Description:</label>
                        <textarea id="editDescription" name="editDescription"></textarea>
                    </div>
                    <div class="dt-modal-form-group">
                        <label for="editStatus">Status:</label>
                        <select id="editStatus" name="editStatus">
                            <option value="Active">Active</option>
                            <option value="Inactive">Inactive</option>
                        </select>
                    </div>
                </div>
                <div class="dt-modal-footer">
                    <button class="dt-modal-btn secondary" onclick="closeModal()">Cancel</button>
                    <button class="dt-modal-btn primary" id="saveEditButton" onClick="saveEditButton()">Save Changes</button>
                </div>
            </div>
        </div>
    </div>
</div>

<div id="deleteModal" class="dt-modal-overlay">
    <div class="dt-modal-dialog">
        <div class="dt-modal-content">
            <div class="dt-modal-image-section">
                <img src="/documents/d/guest/wavy_bus-26_single-11" class="dt-modal-image" alt="Delete">
            </div>
            <div class="dt-modal-content-section">
                <div class="dt-modal-header">
                    <h3 class="dt-modal-title">Confirm Deletion</h3>
                </div>
                <div class="dt-modal-body delete-modal-content">
                    <p>Are you sure you want to delete this category? This action cannot be undone, and all projects under this category will also be permanently deleted</p>
                </div>
                <div class="dt-modal-footer">
                    <button class="dt-modal-btn secondary" id="cancelDeleteButton">Cancel</button>
                    <button class="dt-modal-btn danger" id="confirmDeleteButton">Delete</button>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
$(".hidePopup").click(function () {
	$("#editModal").modal("hide");
	$("#deleteModal").modal("hide");
});
var editingId = null;
var oldCategoryName = ""; 
var deleteId = null;
var deleteRowReference = null;
var dataTable;

$(document).ready(function() {
	new DataTable('#dataTable', {
        columnDefs: [
            {
                targets: [0],
                orderData: [0, 1]
            },
            {
                targets: [1],
                orderData: [1, 0]
            },
            {
                targets: [4],
                orderData: [4, 0]
            }
        ]
    });
	$(".data-table-box").find(".dt-layout-row").first().addClass("hide");
    categoryGetting();
});

/* function showModal(modalId) {
    $('#' + modalId).fadeIn(200);
    $('body').css('overflow', 'hidden');
} */

function closeModal() {
    $('.dt-modal-overlay').fadeOut(200);
    $('body').css('overflow', 'auto');
}

function categoryAdd() {
    var title = $("#title").val().trim();
    var description = $("#description").val().trim();
    
    var isValid = true;
    $(".error-text").hide();

    if (title === "") {
        $("#titleError").text("Category is required").show();
        $("#title").closest('.dt-form-group').addClass('has-error');
        isValid = false;
    } else {
        $("#title").closest('.dt-form-group').removeClass('has-error');
    }

    if (description === "") {
        $("#descError").text("Description is required").show();
        $("#description").closest('.dt-form-group').addClass('has-error');
        isValid = false;
    } else {
        $("#description").closest('.dt-form-group').removeClass('has-error');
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
        $("#title").closest('.dt-form-group').addClass('has-error');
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
            $(".dt-error-message").hide();
            $(".dt-form-group").removeClass('has-error');
        },
        error: function(xhr) {
            alert("Error adding category: " + xhr.responseText);
        }
    });
}

function categoryGetting() {
    $.ajax({
        type: "POST",
        url: "${categoryGettingURL}",
        data: {
            "<portlet:namespace/>title": "title",
        },
        success: function(response) {
            var parsedData = JSON.parse(response);
		    var table = $("#dataTable").DataTable();
		    table.clear(); // Clear previous data from DataTable
		    var counter = 1;
		    var reversedArray = parsedData.jsonAray.reverse();

		    $.each(reversedArray, function (index, entry) {
		    	if (entry.category && entry.category.trim() !== "" && entry.description && entry.description.trim() !== "") {
                    var formattedDate = "";
                    if (entry.createdDate) {
                        var date = new Date(entry.createdDate);
                        var options = { day: '2-digit', month: 'short', year: 'numeric' };
                        formattedDate = date.toLocaleDateString('en-GB', options).replace(' ', ', ');
                    }
			        // Add row to DataTable
			        var rowNode = table.row.add([
			            counter,
			            entry.category,
			            entry.description,
			            entry.totalProjects,
			            formattedDate,
			            entry.projectStatus,
			            '<div class="dt-actions">' +
	                    '<button class="dt-action-btn edit" onclick="editRow(this, ' + entry.id + ')"><i class="fas fa-edit"></i></button>' +
	                    '<button class="dt-action-btn delete" onclick="deleteRow(this, ' + entry.id + ')"><i class="fas fa-trash"></i></button>' +
	                    '</div>'
			        ]).draw(false).node(); // Get row reference
			        counter++;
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
    $('#editModal').modal('show');
    /* showModal('editModal'); */
}

function saveEditButton() {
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
        success: function(response) {
            var jsonResponse = JSON.parse(response);
            
            if (jsonResponse.success) {
                var row = $("#dataTable").find("button[onclick*='" + editingId + "']").closest("tr");
                row.find("td:eq(1)").text(updatedCategory);
                row.find("td:eq(2)").text(updatedDescription);
                row.find("td:eq(5)").text(editStatus);

                closeModal();
            } else {
                $("#editTitleError").text("Category already exists!").show();
                $("#editTitle").closest('.dt-modal-form-group').addClass('has-error');
            }
        },
        error: function(xhr) {
            alert("Error updating category: " + xhr.responseText);
        }
    });
}

function deleteRow(button, id) {
    deleteId = id;
    deleteRowReference = $(button).closest("tr");
   /*  showModal('deleteModal'); */
    $('#deleteModal').modal('show');
}

$("#cancelDeleteButton").click(function() {
    closeModal();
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
            categoryGetting();
            closeModal();
            deleteId = null;
            deleteRowReference = null;
        },
        error: function(xhr) {
            alert("Error deleting category: " + xhr.responseText);
        }
    });
});

$(document).on('click', '.dt-modal-overlay', function(e) {
    if ($(e.target).hasClass('dt-modal-overlay')) {
        closeModal();
    }
});
</script>