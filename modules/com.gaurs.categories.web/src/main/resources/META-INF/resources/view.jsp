<%@ include file="/init.jsp" %>
<script src="https://cdn.datatables.net/1.11.5/js/jquery.dataTables.min.js"></script>
<link rel="stylesheet" href="https://cdn.datatables.net/1.11.5/css/jquery.dataTables.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

<portlet:resourceURL var="addCategoryURL" id="/add/Category"></portlet:resourceURL>
<portlet:resourceURL var="categoryGettingURL" id="/category/Getting/URL"></portlet:resourceURL>
<portlet:resourceURL var="updateCategoryURL" id="/update/Category"></portlet:resourceURL>
<portlet:resourceURL var="deleteCategoryURL" id="/delete/Category"></portlet:resourceURL>

<style>
.dt-wrapper {
    font-family: system-ui;
    background-color: #fff;
}

.dt-table {
    width: 100%;
    font-size: 14px;
    background-color: #fff;
    border-collapse: collapse;
}

.dt-table thead th {
    background-color: #f3faff;
    color: #000;
    font-weight: 500;
    padding: 12px 16px;
    text-align: left;
    height:40px;
    border-bottom: 1px solid #e0e0e0;
}

.dt-table tbody td {
    padding: 13px 10px !important;
    color: #111827;
    border-bottom: none !important;
    background-color: #fff !important;
}

.dt-actions {
    display: flex;
    gap: 8px;
}

.dt-action-btn {
    width: 30px;
    height: 30px;
    border-radius: 4px;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    border: none;
    font-size: 12px;
}

.dt-action-btn.edit {
    background-color: #bdd2ef;
    color: #2867ce;
}

.dt-action-btn.delete {
    background-color: #fbe1e1;
    color: #ff3d00;
}
.dataTables_wrapper .dataTables_length{
 padding-top:10px;
 display:none;
}

.dt-wrapper .dataTables_filter {
    float: right;
    padding: 0px 10px;
    margin-bottom: 0px;
}

.dt-wrapper .dataTables_filter input {
    border: 1px solid #e0e0e0;
    border-radius: 6px;
    padding: 8px 12px;
    font-size: 13px;
    background-color: #fff;
}

.dt-wrapper .dataTables_paginate .paginate_button {
    border: 1px solid #e0e0e0;
    border-radius: 6px;
    padding: 5px 12px;
    margin: 0 2px;
    font-size: 13px;
    background-color: #fff;
}

.dt-wrapper .dataTables_info {
    font-size: 13px;
    color: #6b7280;
    padding-top: 15px;
}

.dt-form-container {
    display: flex;
    align-items: center;
    gap: 80px;
    margin-bottom: 0px;
    background: #fff;
    padding: 15px;
}

.dt-form-group {
    display: flex;
    align-items: center;
    gap: 10px;
    position: relative;
}

.dt-form-group label {
    white-space: nowrap;
    font-weight: 500;
}

.dt-form-group input,
.dt-form-group textarea {
    padding: 8px 12px;
    border: 1px solid #ced4da;
    border-radius: 5px;
    font-size: 14px;
    width: 350px;
}

.dt-form-group textarea {
    height: 38px;
    resize: none;
}

.dt-error-message {
    display: none;
    color: red;
    font-size: 12px;
    position: absolute;
    bottom: -18px;
    left: 0;
}

.dt-primary-btn {
    height: 38px;
    background-color: rgba(115, 189, 27, 1);
    color: #fff;
    border: none;
    padding: 8px 16px;
    cursor: pointer;
    border-radius: 5px;
    font-size: 14px;
    font-weight:600;
}

.dt-description-cell {
    max-width: 300px;
    word-wrap: break-word;
    white-space: normal;
}

.dt-modal-overlay {
    display: none;
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background-color: rgba(0,0,0,0.5);
    z-index: 1050;
    overflow-y: auto;
}

.dt-modal-dialog {
    position: relative;
    width: auto;
    max-width: 800px;
    margin: 30px auto;
    pointer-events: none;
}

.dt-modal-content {
    position: relative;
    display: flex;
    flex-direction: row;
    width: 100%;
    pointer-events: auto;
    background-color: #fff;
    background-clip: padding-box;
    border: none;
    border-radius: 8px;
    outline: 0;
    box-shadow: 0 5px 15px rgba(0,0,0,0.2);
}

.dt-modal-image-section {
    flex: 1;
    padding: 30px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-top-left-radius: 8px;
    border-bottom-left-radius: 8px;
}

.dt-modal-image {
    max-width: 100%;
    max-height: 340px;
    object-fit: contain;
}

.dt-modal-content-section {
    flex: 1;
    padding: 30px;
    display: flex;
    flex-direction: column;
}

.dt-modal-header {
    margin-bottom: 20px;
}

.dt-modal-title {
    margin: 0;
    line-height: 1.5;
    font-size: 22px;
    font-weight: 600;
    color: #2c3e50;
}

.dt-modal-body {
    flex: 1;
}

.dt-modal-footer {
    display: flex;
    align-items: center;
    justify-content: flex-end;
    padding-top: 20px;
    margin-top: 20px;
    border-top: 1px solid #e9ecef;
}

.dt-modal-form-group {
    margin-bottom: 20px;
}

.dt-modal-form-group label {
    display: block;
    margin-bottom: 8px;
    font-weight: 500;
    color: #495057;
}

.dt-modal-form-group input,
.dt-modal-form-group textarea,
.dt-modal-form-group select {
    width: 100%;
    padding: 10px 12px;
    border: 1px solid #ced4da;
    border-radius: 6px;
    font-size: 14px;
    transition: border-color 0.2s;
}

.dt-modal-form-group input:focus,
.dt-modal-form-group textarea:focus,
.dt-modal-form-group select:focus {
    border-color: #80bdff;
    outline: 0;
    box-shadow: 0 0 0 0.2rem rgba(0,123,255,0.25);
}

.dt-modal-form-group textarea {
    min-height: 100px;
}

.dt-modal-btn {
    margin-left: 10px;
    padding: 10px 20px;
    border-radius: 6px;
    font-size: 14px;
    cursor: pointer;
    border: none;
    transition: all 0.2s;
    font-weight: 500;
}

.dt-modal-btn.primary {
    background-color: rgba(115, 189, 27, 1);
    color: white;
}

.dt-modal-btn.secondary {
    background-color: #6c757d;
    color: white;
}

.dt-modal-btn.danger {
    background-color: #dc3545;
    color: white;
}

.dt-modal-btn:hover {
    opacity: 0.9;
    transform: translateY(-1px);
    box-shadow: 0 2px 5px rgba(0,0,0,0.1);
}

.delete-modal-content p {
    font-size: 16px;
    color: #495057;
    margin-bottom: 25px;
}

@media screen and (max-width: 767px) {
    .dt-form-container {
        flex-direction: column;
        align-items: flex-start;
    }
    
    .dt-form-group {
        width: 100%;
    }
    
    .dt-form-group input,
    .dt-form-group textarea {
        width: 100%;
    }
    
    .dt-modal-dialog {
        width: 95%;
        margin: 10px auto;
    }
    
    .dt-modal-content {
        flex-direction: column;
    }
    
    .dt-modal-image-section {
        border-radius: 8px 8px 0 0;
        padding: 20px;
    }
    
    .dt-modal-image {
        max-height: 200px;
    }
}
</style>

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
    <table id="dataTable" class="dt-table display nowrap" width="100%">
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
                    <p>Are you sure you want to delete this category? This action cannot be undone.</p>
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
            $(".dt-error-message").hide();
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