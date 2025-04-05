<%@ include file="/init.jsp" %>
<link rel="stylesheet" href="https://cdn.datatables.net/2.2.2/css/dataTables.dataTables.css">
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

<portlet:resourceURL var="addCategoryURL" id="/add/Category"></portlet:resourceURL>
<portlet:resourceURL var="categoryGettingURL" id="/category/Getting/URL"></portlet:resourceURL>
<portlet:resourceURL var="updateCategoryURL" id="/update/Category"></portlet:resourceURL>
<portlet:resourceURL var="deleteCategoryURL" id="/delete/Category"></portlet:resourceURL>

<div class="dt-form-container">
    <div class="dt-form-group">
        <label for="title">Category:</label>
        <input type="text" id="title" placeholder="Category Name" name="title">
        <span class="dt-error-message" id="titleError"></span>
        <span class="dt-error-message" id="errorCategory"></span>
    </div>

    <div class="dt-form-group">
        <label for="description">Description:</label>
        <textarea id="description" placeholder="Description..." name="description"></textarea>
        <span class="dt-error-message" id="descError"></span>
    </div>

    <button class="dt-primary-btn" id="addButton" onClick="categoryAdd();">Add Category</button>
</div>

<div class="dt-wrapper">
    <table id="dataTable" class="dt-table display" style="width:100%">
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
        <tbody></tbody>
    </table>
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
                    <p>"Are you sure you want to delete this category? This action cannot be undone, and all projects under this category will also be permanently deleted</p>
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
var editingId = null;
var oldCategoryName = ""; 
var deleteId = null;
var deleteRowReference = null;
var dataTable;

$(document).ready(function() {
    dataTable = $('#dataTable').DataTable({
        responsive: true,
        paging: true,
        searching: true,
        ordering: true,
        info: true,
        autoWidth: false,
        dom: '<"top"f>rt<"bottom"lip><"clear">',
        language: {
            search: "",
            searchPlaceholder: "Search..."
        },
        initComplete: function() {
            $('.dataTables_filter input').css('float', 'left');
        }
    });
    
    categoryGetting();
    
    $('.dt-modal-overlay').hide();
});

function showModal(modalId) {
    $('#' + modalId).fadeIn(200);
    $('body').css('overflow', 'hidden');
}

function closeModal() {
    $('.dt-modal-overlay').fadeOut(200);
    $('body').css('overflow', 'auto');
}

function categoryAdd() {
    var title = $("#title").val().trim();
    var description = $("#description").val().trim();
    
    var isValid = true;
    $(".dt-error-message").hide();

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
            var reversedArray=parsedData.jsonAray.reverse();
            
            dataTable.clear();
            
            $.each(reversedArray, function(index, entry) {
                if (entry.category && entry.category.trim() !== "" && entry.description && entry.description.trim() !== "") {
                    var formattedDate = "";
                    if (entry.createdDate) {
                        var date = new Date(entry.createdDate);
                        var options = { day: '2-digit', month: 'short', year: 'numeric' };
                        formattedDate = date.toLocaleDateString('en-GB', options).replace(' ', ', ');
                    }
                    
                    dataTable.row.add([
                        index + 1,
                        entry.category,
                        '<div class="dt-description-cell">' + entry.description + '</div>',
                        entry.totalProjects,
                        formattedDate,
                        entry.projectStatus,
                        '<div class="dt-actions">' +
                        '<button class="dt-action-btn edit" onclick="editRow(this, ' + entry.id + ')"><i class="fas fa-edit"></i></button>' +
                        '<button class="dt-action-btn delete" onclick="deleteRow(this, ' + entry.id + ')"><i class="fas fa-trash"></i></button>' +
                        '</div>'
                    ]).draw();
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

    showModal('editModal');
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
    showModal('deleteModal');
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