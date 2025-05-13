<portlet:resourceURL var="uploadDocumentsUrl" id="/upload/document/Data"></portlet:resourceURL>
<portlet:resourceURL var="fetchUploadedFilesUrl" id="/fetch/document/Data"></portlet:resourceURL>
<portlet:resourceURL var="fetchPendingDocumentsUrl" id="/fetch/pending/Data"></portlet:resourceURL>
<portlet:resourceURL var="updateDocumentStatusUrl" id="/update/pending/status"></portlet:resourceURL>
<%if(friendlyURL=="document-workflow") {%>
<script>
 $(document).ready(function() {
	  fetchUploadedFiles();
}); 
 

function updateFileName(input) {
    const fileName = input.files.length > 0 ? input.files[0].name : "No file chosen";
    document.getElementById("file-name").textContent = fileName;
    document.getElementById("ticket-btn").disabled = !input.files.length;
}
	
function uploadDocuments(fileID, folderName) {
    $.ajaxFileUpload({
        secureuri: false,
        method: "POST",
        fileElementId: fileID,
        url: "${uploadDocumentsUrl}",
        dataType: 'text', 
        data: {
            "<portlet:namespace/>fileID": fileID,
            "<portlet:namespace/>command": "fileUpload",
            "<portlet:namespace/>folderName": folderName
        },
        async: false,
        success: function (data, status) {
            try {
                if (typeof data === "string") {
                    data = data.trim();
                    if (data.startsWith('"') && data.endsWith('"')) {
                        data = data.slice(1, -1);
                    }
                }

                var response = JSON.parse(data.replace(/\\"/g, '"')); 

                if (response.fileData && response.fileData.length > 0) {
                    var tableBody = document.querySelector("#documentTable tbody");

                    // Append new data instead of clearing table
                    for (var i = 0; i < response.fileData.length; i++) {
                        var file = response.fileData[i];
                        var row = document.createElement("tr");

                        var cell1 = document.createElement("td");
                        cell1.innerHTML = tableBody.rows.length + 1; 
                        row.appendChild(cell1);

                        var cell2 = document.createElement("td");
                        cell2.innerHTML = file.fileName;
                        row.appendChild(cell2);

                        var cell3 = document.createElement("td");
                        var link = document.createElement("a");
                        link.href = file.fileURL;
                        link.target = "_blank";
                        link.innerHTML = file.fileName; 
                        cell3.appendChild(link);
                        row.appendChild(cell3);

                        tableBody.appendChild(row);
                    }
                }
            } catch (e) {
            }
        },
        error: function (data, status, e) {
        }
    });
}

function fetchUploadedFiles() {
    var groupId = <%=themeDisplay.getScopeGroupId()%>,
    $.ajax({
        type: "POST",
        url: "${fetchUploadedFilesUrl}",
        data: {
            "<portlet:namespace/>folderName": folderName
        },
        success: function (data) {
            try {
                // Clean response string
                if (typeof data === "string") {
                    data = data.trim();
                    if (data.startsWith('"') && data.endsWith('"')) {
                        data = data.slice(1, -1);
                    }
                }

                var response = JSON.parse(data.replace(/\\"/g, '"')); 
                if (response.length > 0) {
                    var tableBody = document.querySelector("#documentTable tbody");

                    // Clear table before appending new data
                    tableBody.innerHTML = "";

                    // Append new data
                    response.forEach(function (file, index) {
                        var row = document.createElement("tr");

                        var cell1 = document.createElement("td");
                        cell1.innerHTML = index + 1; // Auto-increment serial number
                        row.appendChild(cell1);

                        var cell2 = document.createElement("td");
                        cell2.innerHTML = file.fileName;
                        row.appendChild(cell2);

                        var cell3 = document.createElement("td");
                        var link = document.createElement("a");
                        link.href = file.downloadLink;
                        link.target = "_blank";
                        link.innerHTML = file.fileName; 
                        cell3.appendChild(link);
                        row.appendChild(cell3);

                        tableBody.appendChild(row);
                    });
                }
            } catch (e) {
            }
        },
        error: function (data) {
        },
    });
}

</script>

<%}else if(friendlyURL=="document-admin"){%>


<script>

var deleteRowReference = null;
var deleteId = null;

var approveRowReference = null;
var approveId = null;


$(document).on("click", ".hidePopup", function () {
    $("#approveModal").modal("hide");
    $("#deleteModal").modal("hide");
});

var table;

$(document).ready(function () {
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
	table= $("#dataTable").DataTable()

    fetchUploadedPendingFiles(); 
});


function fetchUploadedPendingFiles() {
    var groupId = <%= themeDisplay.getScopeGroupId() %>;

    $.ajax({
        type: "GET",
        url: "${fetchPendingDocumentsUrl}",
        data: {
            "<portlet:namespace/>groupId": groupId,
        },
        success: function (data) {
            try {
                if (typeof data === "string") {
                    data = data.trim();
                    if (data.startsWith('"') && data.endsWith('"')) {
                        data = data.slice(1, -1);
                    }
                }

                var parsedData = JSON.parse(data);

                table.clear(); // Clear previous entries

                let counter = 1;

                $.each(parsedData, function (index, file) {
                	var fileName = file.fileName || "Not Available";
                	var downloadLink = file.downloadLink
                	    ? '<a href="' + file.downloadLink + '" target="_blank">' + fileName + '</a>'
                	    : fileName;

                	    var actions = 
                	        '<div class="dt-actions">' +
                	            '<button class="dt-action-btn edit" title="Approve" style="margin-left: 8px;" onclick="approveRow(this, ' + file.fileEntryId+ ')"><i class="fas fa-check"></i></button>' +
                	            '<button class="dt-action-btn delete" title="Reject" style="margin-left: 8px;" onclick="deleteRow(this, ' + file.fileEntryId+ ')"><i class="fas fa-times"></i></button>' +
                	        '</div>';


                    table.row.add([
                        counter,
                        fileName,
                        file.uploader || "Not Available",
                        file.categoryFolder || "Not Available",
                        file.projectFolder || "Not Available",
                        file.defaultfolderName || "Not Available",
                        downloadLink,
                        actions
                    ]).draw(false);
                    counter++;
                });

            } catch (e) {
            }
        },
        error: function(xhr, status, error) {
        }
    });
}

function deleteRow(button, id) {
    deleteId = id;
    deleteRowReference = $(button).closest("tr");
   /*  showModal('deleteModal'); */
    $('#deleteModal').modal('show');
}
function approveRow(button, id) {
	approveId = id;
	approveRowReference = $(button).closest("tr");
   /*  showModal('deleteModal'); */
    $('#approveModal').modal('show');
}


$(document).on("click", "#confirmDeleteButton", function () {
    if (deleteId === null || deleteRowReference === null) return;
    updateDocumentStatus(deleteId,"reject");
});
$(document).on("click", "#confirmApproveButton", function () {
    if (approveId === null || approveRowReference === null) return;
    updateDocumentStatus(approveId,"approve");
});

	
	
	function updateDocumentStatus(fileEntryId, action) {
    $.ajax({
        type: "POST",
        url: "${updateDocumentStatusUrl}",
        data: {
            "<portlet:namespace/>fileEntryId": fileEntryId,
            "<portlet:namespace/>action": action
        },
        success: function(response) {
        	 try {
                 // If response is string, parse it
                 if (typeof response === "string") {
                     response = JSON.parse(response);
                 }

                 if (response.status === "success") {
                	 Liferay.Util.openToast({message: "Document status updated successfully", type: 'success'});
                	 location.reload(); // Refresh table
                 } else {
                	 Liferay.Util.openToast({message: "Error occured while updating document status", type: 'danger'});
                 }
             } catch (e) {
             }
        },
        error: function() {
        }
    });
}


</script>

<%}%>