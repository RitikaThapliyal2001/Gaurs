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
    align-items: flex-start;
    gap: 80px;
    margin-bottom: 0px;
    background: #fff;
    padding: 15px;
    position: relative;
}

.dt-form-group {
    display: flex;
    flex-direction: column;
    gap: 5px;
    position: relative;
    flex: 1;
}

.dt-form-group label {
    white-space: nowrap;
    font-weight: 500;
    font-size: 14px;
    color: #4a5568;
    margin-bottom: 4px;
}

.dt-form-group input,
.dt-form-group textarea {
    padding: 8px 12px;
    border: 1px solid #e2e8f0;
    border-radius: 5px;
    font-size: 14px;
    width: 100%;
    height:40px;
    transition: all 0.2s ease;
}

.dt-form-group textarea {
    height: 40px;
    resize: none;
}

.dt-form-group input:focus,
.dt-form-group textarea:focus {
    border-color: #3182ce;
    box-shadow: 0 0 0 1px #3182ce;
    outline: none;
}

.dt-error-message {
    display: none;
    color: #e53e3e;
    font-size: 12px;
    margin-top: 4px;
    background: #fff5f5;
    padding: 4px 8px;
    border-radius: 4px;
    border-left: 3px solid #e53e3e;
    position: absolute;
    bottom: -28px;
    width: 100%;
    box-sizing: border-box;
}

.dt-form-group.has-error input,
.dt-form-group.has-error textarea {
    border-color: #e53e3e;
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
    margin-top: 22px;
    transition: all 0.2s ease;
}

.dt-primary-btn:hover {
    background-color: rgba(100, 170, 20, 1);
    transform: translateY(-1px);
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
    backdrop-filter: blur(3px);
}

.dt-modal-dialog {
    position: relative;
    width: auto;
    max-width: 900px;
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
    border-radius: 12px;
    outline: 0;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    overflow: hidden;
}

.dt-modal-image-section {
    flex: 1;
    padding: 40px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.dt-modal-image {
    width: 100%;
    height: 400px;
    object-fit: contain;
    border-radius: 8px;
}

.dt-modal-content-section {
    flex: 1;
    padding: 40px;
    display: flex;
    flex-direction: column;
}

.dt-modal-header {
    margin-bottom: 20px;
    padding-bottom: 15px;
    border-bottom: 1px solid #f0f0f0;
}

.dt-modal-title {
    margin: 0;
    line-height: 1.3;
    font-size: 28px;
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
    border-top: 1px solid #f0f0f0;
}

.dt-modal-form-group {
    margin-bottom: 25px;
    position: relative;
}

.dt-modal-form-group label {
    display: block;
    margin-bottom: 8px;
    font-weight: 500;
    color: #495057;
    font-size: 15px;
}

.dt-modal-form-group input,
.dt-modal-form-group textarea,
.dt-modal-form-group select {
    width: 100%;
    padding: 12px 15px;
    border: 1px solid #e0e0e0;
    border-radius: 8px;
    font-size: 15px;
    transition: all 0.3s ease;
    background-color: #f9f9f9;
}

.dt-modal-form-group input:focus,
.dt-modal-form-group textarea:focus,
.dt-modal-form-group select:focus {
    border-color: #4a90e2;
    background-color: #fff;
    box-shadow: 0 0 0 3px rgba(74,144,226,0.1);
    outline: none;
}

.dt-modal-form-group textarea {
    min-height: 120px;
    resize: vertical;
}

.dt-modal-btn {
    margin-left: 10px;
    padding: 12px 24px;
    border-radius: 8px;
    font-size: 15px;
    cursor: pointer;
    border: none;
    transition: all 0.3s ease;
    font-weight: 500;
}

.dt-modal-btn.primary {
    background-color: #4a90e2;
    color: white;
}

.dt-modal-btn.primary:hover {
    background-color: #3a7bc8;
    transform: translateY(-2px);
    box-shadow: 0 4px 8px rgba(0,0,0,0.1);
}

.dt-modal-btn.secondary {
    background-color: #f0f0f0;
    color: #555;
}

.dt-modal-btn.secondary:hover {
    background-color: #e0e0e0;
    transform: translateY(-2px);
    box-shadow: 0 4px 8px rgba(0,0,0,0.1);
}

.dt-modal-btn.danger {
    background-color: #e74c3c;
    color: white;
}

.dt-modal-btn.danger:hover {
    background-color: #c0392b;
    transform: translateY(-2px);
    box-shadow: 0 4px 8px rgba(0,0,0,0.1);
}

.delete-modal-content p {
    font-size: 16px;
    color: #555;
    margin-bottom: 25px;
    line-height: 1.6;
}

@media screen and (max-width: 992px) {
    .dt-modal-dialog {
        max-width: 700px;
    }
    
    .dt-modal-image-section,
    .dt-modal-content-section {
        padding: 30px;
    }
}

@media screen and (max-width: 767px) {
    .dt-form-container {
        flex-direction: column;
        align-items: flex-start;
        gap: 20px;
    }
    
    .dt-form-group {
        width: 100%;
    }
    
    .dt-primary-btn {
        margin-top: 10px;
        width: 100%;
    }
    
    .dt-modal-dialog {
        width: 95%;
        margin: 10px auto;
        max-width: none;
    }
    
    .dt-modal-content {
        flex-direction: column;
    }
    
    .dt-modal-image-section {
        padding: 20px;
        border-radius: 8px 8px 0 0;
    }
    
    .dt-modal-image {
        height: 250px;
    }
    
    .dt-modal-content-section {
        padding: 25px;
    }
    
    .dt-modal-btn {
        padding: 10px 18px;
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