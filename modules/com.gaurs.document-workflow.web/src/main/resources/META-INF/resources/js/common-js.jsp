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
    debugger;
    $.ajaxFileUpload({
        secureuri: false,
        method: "POST",
        fileElementId: fileID,
        url: "${uploadDocumentsUrl}",
        dataType: 'text', // Response is coming as plain text
        data: {
            "<portlet:namespace/>fileID": fileID,
            "<portlet:namespace/>command": "fileUpload",
            "<portlet:namespace/>folderName": folderName
        },
        async: false,
        success: function (data, status) {
            try {
                // First, remove unwanted double quotes around JSON string
                if (typeof data === "string") {
                    data = data.trim();
                    if (data.startsWith('"') && data.endsWith('"')) {
                        data = data.slice(1, -1);
                    }
                }

                var response = JSON.parse(data.replace(/\\"/g, '"')); // Fix escaped quotes

                if (response.fileData && response.fileData.length > 0) {
                    var tableBody = document.querySelector("#documentTable tbody");

                    // Append new data instead of clearing table
                    for (var i = 0; i < response.fileData.length; i++) {
                        var file = response.fileData[i];
                        var row = document.createElement("tr");

                        var cell1 = document.createElement("td");
                        cell1.innerHTML = tableBody.rows.length + 1; // Auto-increment serial number
                        row.appendChild(cell1);

                        var cell2 = document.createElement("td");
                        cell2.innerHTML = file.fileName;
                        row.appendChild(cell2);

                        var cell3 = document.createElement("td");
                        var link = document.createElement("a");
                        link.href = file.fileURL;
                        link.target = "_blank";
                        link.innerHTML = file.fileName; // Show document name as the link text
                        cell3.appendChild(link);
                        row.appendChild(cell3);

                        tableBody.appendChild(row);
                    }
                }
            } catch (e) {
                console.error("Error parsing JSON response: ", e);
            }
        },
        error: function (data, status, e) {
            console.error("Upload failed:", e);
        }
    });
}

function fetchUploadedFiles() {
    debugger;
    var folderName = "Gaur Normal User";
    var groupId = <%=themeDisplay.getScopeGroupId()%>,
        applicationId = 0;

    $.ajax({
        type: "POST",
        url: "${fetchUploadedFilesUrl}",
        data: {
            "<portlet:namespace/>folderName": folderName,
            "<portlet:namespace/>groupId": groupId,
            "<portlet:namespace/>applicationId": applicationId,
        },
        success: function (data) {
            debugger;
            try {
                // Clean response string
                if (typeof data === "string") {
                    data = data.trim();
                    if (data.startsWith('"') && data.endsWith('"')) {
                        data = data.slice(1, -1);
                    }
                }

                var response = JSON.parse(data.replace(/\\"/g, '"')); // Fix escaped quotes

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
                        link.href = file.downloadLink; // Updated key to use "downloadLink"
                        link.target = "_blank";
                        link.innerHTML = file.fileName; // Show document name as the link text
                        cell3.appendChild(link);
                        row.appendChild(cell3);

                        tableBody.appendChild(row);
                    });
                }
            } catch (e) {
                console.error("Error parsing JSON response: ", e);
            }
        },
        error: function (data) {
            console.error("Error fetching uploaded files.");
        },
    });
}

</script>

<%}else if(friendlyURL=="document-admin"){%>


<script>
$(document).ready(function() {
	  fetchUploadedPendingFiles();
});


function fetchUploadedPendingFiles() {
    debugger;
    var folderName = "Gaur Normal User";
    var groupId = <%= themeDisplay.getScopeGroupId() %>;
    var applicationId = 0;

    $.ajax({
        type: "GET",
        url: "${fetchPendingDocumentsUrl}",
        data: {
            "<portlet:namespace/>folderName": folderName,
            "<portlet:namespace/>groupId": groupId,
            "<portlet:namespace/>applicationId": applicationId
        },
        success: function (data) {
            debugger;
            try {
                console.log("📥 Raw Response:", data);

                // Clean response string if needed
                if (typeof data === "string") {
                    data = data.trim();
                    if (data.startsWith('"') && data.endsWith('"')) {
                        data = data.slice(1, -1);
                    }
                }

                var response = JSON.parse(data.replace(/\\"/g, '"')); // Fix escaped quotes
                console.log("📥 Parsed JSON Response:", response);

                var tableBody = document.querySelector("#documentTable1 tbody");

                // Ensure tableBody exists
                if (!tableBody) {
                    console.error("❌ Table body element with ID 'documentTable1' not found.");
                    alert("Table body not found! Ensure it exists in the DOM.");
                    return;
                }

                // Clear old table data
                tableBody.innerHTML = "";

                if (response.length === 0) {
                    tableBody.innerHTML = "<tr><td colspan='4' style='text-align:center;'>No pending documents found.</td></tr>";
                    return;
                }

                // Append new data using document.createElement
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
                    link.href = file.downloadLink; // Updated key to use "downloadLink"
                    link.target = "_blank";
                    link.innerHTML = file.fileName; // Show document name as the link text
                    cell3.appendChild(link);
                    row.appendChild(cell3);

                    var cell4 = document.createElement("td");

                    var approveBtn = document.createElement("button");
                    approveBtn.innerHTML = "Approve";
                    approveBtn.onclick = function () {
                        updateDocumentStatus(file.fileEntryId, "approve");
                    };
                    cell4.appendChild(approveBtn);

                    var rejectBtn = document.createElement("button");
                    rejectBtn.innerHTML = "Reject";
                    rejectBtn.onclick = function () {
                        updateDocumentStatus(file.fileEntryId, "reject");
                    };
                    cell4.appendChild(rejectBtn);

                    row.appendChild(cell4);

                    tableBody.appendChild(row);
                });

                console.log("✅ Table updated successfully.");
            } catch (e) {
                console.error("❌ Error parsing JSON response: ", e);
                alert("Error parsing server response.");
            }
        },


        error: function(xhr, status, error) {
            console.error("❌ Error fetching pending documents:", status, error);
            alert("Error fetching pending documents. Please try again.");
        }
    });
}

function updateDocumentStatus(fileEntryId, action) {
	debugger;
    $.ajax({
        type: "POST",
        url: "${updateDocumentStatusUrl}",
        data: {
            "<portlet:namespace/>fileEntryId": fileEntryId,
            "<portlet:namespace/>action": action
        },
        success: function(response) {
        	debugger;
            alert("Document " + action + "d successfully!");
            location.reload(); // Refresh table after update
        },
        error: function() {
            alert("Error updating document status.");
        }
    });
}


</script>














<%}%>