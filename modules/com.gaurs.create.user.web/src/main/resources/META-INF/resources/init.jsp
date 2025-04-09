<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%@ taglib uri="http://java.sun.com/portlet_2_0" prefix="portlet" %>

<%@ taglib uri="http://liferay.com/tld/aui" prefix="aui" %><%@
taglib uri="http://liferay.com/tld/portlet" prefix="liferay-portlet" %><%@
taglib uri="http://liferay.com/tld/theme" prefix="liferay-theme" %><%@
taglib uri="http://liferay.com/tld/ui" prefix="liferay-ui" %>

<liferay-theme:defineObjects />

<portlet:defineObjects />
<div class="modal fade" id="editUserModal" tabindex="-1" aria-labelledby="editUserModalLabel" aria-hidden="true" style="display: none;">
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
				<form id="editUserForm" class="form-content">
					<div class="row">
						<div class="col-md-4">
							<div class="form-group">
							<label for="edit-first-name">First Name</label>
							<input type="text" class="form-control" placeholder="First Name" id="edit-first-name" name="edit-first-name" required>
							<span id="edit-first-name-validation" class="hide error-text">First name cannot be empty</span>
							</div>
						</div>
						<div class="col-md-4">
							<div class="form-group">
							<label for="edit-last-name">Last Name</label>
							<input type="text" class="form-control" placeholder="Last Name" id="edit-last-name" name="edit-last-name" required>
							<span id="edit-last-name-validation" class="hide error-text">Last name cannot be empty</span>
							</div>
						</div>
						<div class="col-md-4">
							<div class="form-group">
							<label for="edit-email">Email Address</label>
							<input type="email" class="form-control"  placeholder="brooklynSimmons@example.com" id="edit-email" name="edit-email" required>
								<span id="edit-email-validation" class="hide error-text"></span>
								<span id="edit-email-validation-blank" class="hide error-text">Email cannot be empty</span>
							</div>
						</div>
						<div class="col-md-4">
							<div class="form-group">
								<label for="edit-role">Role</label>
								<div class="select-wrapper">
									<select class="form-control select2"
										id="edit-role" name="edit-role" required>
										<option selected disabled>Select Role</option>
										<!-- <option value="Admin">Admin</option>
										<option value="Manager">Manager</option>
										<option value="User">User</option>
										<option value="Guest">Guest</option> -->
									</select> 
									<span id="edit-role-validation" class="hide error-text">Role cannot be empty</span>
								</div>
							</div>
						</div>
						<div class="col-md-4">
							<div class="form-group">
							<label for="edit-department">Department</label>
							<input type="text" class="form-control" placeholder="Department" id="edit-department" name="edit-department" required>
							<span id="edit-department-validation" class="hide error-text">Department cannot be empty</span>
							</div>
						</div>
						<div class="col-md-4">
			             	<div class="form-group"><label for="edit-consultant">Type of Consultant</label>
				            	<div class="edit-consultant-box select-wrapper">
					              	<select class="form-control select2" id="edit-consultant" name="edit-consultant" required="">
										<option selected disabled>Select Consultant</option>
										<option value="Internal Consultant">Internal Consultant</option>
										<option value="External Consultant">External Consultant</option>
									</select>  
									<span id="edit-consultant-validation" class="hide error-text">Type of consultant cannot be empty</span>
				              	</div> 
			               </div>
			            </div>
						<input type="hidden" id="original-role-val" name="original-role-val" />
						<input type="hidden" id="original-email-val" name="original-email-val" />
						<div class="col-md-6">
							<div class="form-group">
								<label for="edit-password">Password</label>
								<div class="password-box">
									<input type="password" class="form-control" placeholder="Password" id="edit-password" name="edit-password" required>
									<!-- <span class="eye-icon" id="toggle-password">
										<i id="eye-icon" class="fa fa-eye"></i>
									</span> -->
								</div>
							</div>
						</div>
						<div class="col-md-6">
							<div class="form-group">
								<label for="edit-confirm-password">Confirm Password</label>
								<div class="password-box">
									<input type="password" class="form-control" placeholder="Confirm Password" id="edit-confirm-password" name="edit-confirm-password" required>
									<span class="eye-icon" id="toggle-password">
										<i id="eye-icon" class="fa fa-eye"></i>
									</span>
								</div>
								<span
							id="edit-confirm-password-validation" class="hide error-text">Passwords
							do not match</span>
							</div>
						</div>
					</div>
					<input type="hidden" id="edit-user-id" name="edit-user-id" />
				</form>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn close-btn hidePopup" data-bs-dismiss="modal">Cancel</button>
				<button type="button" class="btn update-btn" onclick="editUser()">Update</button>
			</div>
		</div>
	</div>
</div>
<!-- Delete modal -->
<div class="modal fade" id="deleteUserModal" tabindex="-1" aria-labelledby="deleteUserModalLabel" aria-hidden="true" style="display: none;">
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
							 <p>Are you sure you want to delete this user? This action cannot be undone.</p>
						</div>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn close-btn hidePopup" data-bs-dismiss="modal">Cancel</button>
				<button type="button" class="btn update-btn hidePopup" onclick="deleteUser()">Delete</button>
			</div>
		</div>
	</div>
</div>
<script>
$(".hidePopup").click(function () {
	$("#editUserModal").modal("hide");
	$("#deleteUserModal").modal("hide");
});
</script>