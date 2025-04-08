<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%@ taglib uri="http://java.sun.com/portlet_2_0" prefix="portlet" %>

<%@ taglib uri="http://liferay.com/tld/aui" prefix="aui" %><%@
taglib uri="http://liferay.com/tld/portlet" prefix="liferay-portlet" %><%@
taglib uri="http://liferay.com/tld/theme" prefix="liferay-theme" %><%@
taglib uri="http://liferay.com/tld/ui" prefix="liferay-ui" %>

<liferay-theme:defineObjects />

<portlet:defineObjects />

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
					<div class="col-md-6">
						<div class="form-group">
							<label for="edit-first-name">Category</label>
							<input type="text" class="form-control" placeholder="Category" id="editTitle" name="editTitle">
							<span class="error-text" id="editTitleError"></span>
						</div>
					</div>
					<div class="col-md-6">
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
					<div class="col-md-12">
						<div class="form-group">
							<label for="edit-first-name">Description</label>
							<textarea class="form-control" id="editDescription" name="description" placeholder="Description..."></textarea>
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
							 <p>Are you sure you want to delete this Category? All projects within it will also be deleted. This action cannot be undone.</p>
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