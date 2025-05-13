<%@ include file="/init.jsp"%>
<%@ include file="/js/common-js.jsp"%>
<!-- DataTables CSS -->
<link rel="stylesheet" href="https://cdn.datatables.net/2.2.2/css/dataTables.dataTables.css">
<!-- DataTables CDN -->
<script src="https://cdn.datatables.net/2.2.2/js/dataTables.js"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
 

<%if(friendlyURL=="document-workflow") {%>


<form>
	<input type="file" id="establishmentSignaturefactoriesBtn" hidden=""
		name="<portlet:namespace/>establishmentSignaturefactoriesBtn"
		onchange="updateFileName(this)"> <label
		for="establishmentSignaturefactoriesBtn" class="choose-sign-btn">
		<span class="mr-2"> <svg width="14" height="17"
				viewBox="0 0 14 17" fill="none" xmlns="http://www.w3.org/2000/svg">
                <path
					d="M5 13H9C9.55 13 10 12.55 10 12V6.99997H11.59C12.48 6.99997 12.93 5.91997 12.3 5.28997L7.71 0.699971C7.32 0.309971 6.69 0.309971 6.3 0.699971L1.71 5.28997C1.08 5.91997 1.52 6.99997 2.41 6.99997H4V12C4 12.55 4.45 13 5 13ZM1 15H13C13.55 15 14 15.45 14 16C14 16.55 13.55 17 13 17H1C0.45 17 0 16.55 0 16C0 15.45 0.45 15 1 15Z"
					fill="#ffffff"></path>
            </svg>
	</span> Upload Signature
	</label> <span id="file-name" class="file-info">No file chosen</span>

	<button id="ticket-btn"
		onclick="uploadDocuments('establishmentSignaturefactoriesBtn','Gaur Normal User');"
		type="button" disabled>Upload</button>
</form>

<table id="documentTable" border="1">
	<thead>
		<tr>
			<th>Serial No.</th>
			<th>Document Name</th>
			<th>Download Link</th>
		</tr>
	</thead>
	<tbody></tbody>
</table>

<%}else if(friendlyURL=="document-admin"){%>

<div class="container-fluid">
			<div class="user-table data-table-box">
				<table id="dataTable" class="dt-table display">
			        <thead>
			         <tr>
						<th>S.No</th>
						<th>Document Name</th>
						<th>Uploaded By</th>
						<th>Category</th>
						<th>Project</th>
						<th>Department</th>
						<th>Preview</th>
						<th>Actions</th>
					</tr>
			        </thead>
			        <tbody id="dataTableList">
						<!-- Dynamic content goes here -->
					</tbody>
			    </table>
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
							 <h3>Confirm Rejection</h3>
						</div>
						<div class="col-md-12">
							 <p>Are you sure you want to reject this document?</p>
						</div>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn close-btn hidePopup" data-bs-dismiss="modal">Cancel</button>
				<button type="button" class="btn update-btn hidePopup" id="confirmDeleteButton">Reject</button>
			</div>
		</div>
	</div>
</div>

		<!-- Approve modal -->
<div class="modal fade" id="approveModal" tabindex="-1" aria-labelledby="approveUserModalLabel" aria-hidden="true" style="display: none;">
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
							 <h3>Confirm approval</h3>
						</div>
						<div class="col-md-12">
							 <p>Are you sure you want to approve this document?</p>
						</div>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn close-btn hidePopup" data-bs-dismiss="modal">Cancel</button>
				<button type="button" class="btn update-btn hidePopup" id="confirmApproveButton">Approve</button>
			</div>
		</div>
	</div>
</div>
<%}%>