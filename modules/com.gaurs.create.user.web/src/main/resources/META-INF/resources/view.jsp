<%@ include file="/init.jsp"%>
<portlet:resourceURL var="settingCaptachaChallangeUrl" id="setting/captacha/challange/url"></portlet:resourceURL>
<portlet:resourceURL var="challengeVerificationUrl" id="/challenge/verification/url"></portlet:resourceURL>
<portlet:resourceURL var="userDataInfo" id="/user/Data/Info"></portlet:resourceURL>
<portlet:resourceURL var="fetchingLiferayRole" id="/fetching/liferay/role"></portlet:resourceURL>
<portlet:resourceURL var="gettingUserList" id="/getting/user/list"></portlet:resourceURL>
<portlet:resourceURL var="editUserDetails" id="/edit/user/details"></portlet:resourceURL>
<portlet:resourceURL var="deleteUser" id="/delete/user"></portlet:resourceURL>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<style>
body{
	font-family : var(--font-family-base);
}
.user-management{
	background-color: var(--white);
}
.form-group{
	padding: 0 2rem 0 0;
	margin-bottom: 1rem;
}
.form-group label{
	font-size: var(--font-size-base);
    font-weight: var(--font-weight-normal);
    color: var(--black);
}
.form-group .error-text{
	font-size: var(--font-size-sm);
    font-weight: var(--font-weight-normal);
    color: var(--danger);
}
.form-group .form-control{
	background: transparent;
    border: 1px solid var(--gray-500);
    border-radius: 8px;
    font-weight: 500;
    padding-left: 0.45rem;
    font-size: var(--font-size-sm);
    color: var(--gray-800);
}
.form-control.focus, .form-control:focus-visible, select.form-control:focus-visible{
	background: transparent;
    border: 1px solid var(--gray-500);
    box-shadow: none;
}
input:-internal-autofill-selected{
	background: transparent;
    border: 1px solid var(--gray-500);
    box-shadow: none;
}
.select-wrapper::after {
  content: "";
  position: absolute;
  right: 12px;
  top: 50%;
  width: 8px;
  height: 8px;
  border-left: 2px solid var(--gray-900);
  border-bottom: 2px solid var(--gray-900);
  transform: translateY(-50%) rotate(-45deg);
  pointer-events: none;
}
.select-wrapper {
  position: relative;
  display: inline-block;
  width: 100%;
}
.submit-btn{
	background-color: var(--primary);
	color: var(--white);
    border: 1px solid var(--primary);
    border-radius: 4px;
    font-size: var(--font-size-base);
    font-weight: var(--font-weight-semi-bold);
    margin-top: 1rem;
    width: 423px;
    height: 47px;
}
.captcha-img{
	height: 2.5rem;
	width: 50%;
}
.user-creation-form{
	padding: 1rem;
}

/* Password box css */
.password-box {
  position: relative;
}
 
.eye-icon {
  position: absolute;
  top: 50%;
  right: 10px;
  transform: translateY(-50%);
  cursor: pointer;
  color: var(--gray-800);
  font-size: var(--font-size-sm);
}
 
.eye-icon:hover {
  color: var(--gray-900);
}

/* modal css */
.modal-content{
	border-radius: 0;
}
.modal-header, .modal-body, .modal-footer{
	border:none;
}
.modal-header button{
	font-size: 2rem;
	background: transparent;
    border: none;
}
.modal-body .form-group{
	padding:0;
}
.modal-body .form-group .form-control{
	border-radius: 0px;
}
.modal-footer{
    display: flex;
    justify-content: center;
}
.modal-footer button{
	padding: 0.35rem 3rem;
    margin: 0 0.55rem;
    font-size: var(--h5-font-size);
    border-radius: 0;
    color: var(--white);
}
.modal-footer button:hover{
	color: var(--white);
}
.modal-footer .close-btn{
    background-color: var(--gray-800);
    border: 1px solid var(--gray-800);
}
.modal-footer .update-btn{
    background-color: #3AAF3C;
    border: 1px solid #3AAF3C;
}
</style>
<section class="user-management">
	<div class="user-creation-form">
		<div class="container-fluid">
			<div class="row">
				<div class="col-md-4">
					<div class="form-group">
						<label for="first-name">First Name</label> 
						<input type="text" class="form-control" id="first-name" name="first-name" placebolder="Name" required>
						<span id="first-name-validation" class="hide error-text">Please enter First Name</span>
					</div>
				</div>
				<div class="col-md-4">
					<div class="form-group">
						<label for="last-name">Last Name</label> 
						<input type="text" class="form-control" id="last-name" name="last-name" required>
						<span id="last-name-validation" class="hide error-text">Please enter Last Name</span>
					</div>
				</div>
				<div class="col-md-4">
					<div class="form-group">
						<label for="product-name">Email Address</label>
						<input type="text" class="form-control" id="email" name="email" required> 
						<span id="email-validation" class="hide error-text"></span>
					</div>
				</div>
				<div class="col-md-4">
					<div class="form-group">
						<label for="role">Role</label> 
						<div class="select-wrapper">
							<select class="form-control select2"
								id="role" name="role" required>
								<option selected disabled>Please Select Role</option>
								<option value="Admin">Admin</option>
								<option value="Manager">Manager</option>
								<option value="User">User</option>
								<option value="Guest">Guest</option>
							</select> 
						</div>
						<span id="role-validation" class="hide error-text">Please select a Role</span>
					</div>
				</div>
				<div class="col-md-4">
					<div class="form-group">
						<label for="product-name">Department</label>
						<input type="text" class="form-control" id="department" name="department"
							required>
					</div>
				</div>
				<div class="col-md-4">
					<div class="form-group">
						<label for="password">Password</label> 
						<div class="password-box">
							<input type="password" class="form-control" id="password" name="password" required>
							<span class="eye-icon" id="toggle-password">
        						<i id="eye-icon" class="fa fa-eye"></i>
     					 	</span>
						</div>
						<span id="password-validation" class="hide error-text">Please enter Password</span>
					</div>
				</div>
				<div class="col-md-4">
					<div class="form-group">
						<label for="confirm-password">Confirm Password</label> 
						<div class="password-box">
							<input type="password" class="form-control" id="confirm-password" name="confirm-password" required>
							<span class="eye-icon" id="toggle-password">
        						<i id="eye-icon" class="fa fa-eye"></i>
     					 	</span>
						</div>
						<span id="confirm-password-validation" class="hide error-text">Passwords do not match</span>
					</div>
				</div>
				<div class="col-md-4">
					<div class="form-group">
						<label for="captchaImage">Captcha</label>
						<div class="captcha-images">
							<img id="captchaImage" alt="captcha"
								src="data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAHgAAABECAYAAABK3PEEAAAACXBIWXMAAC4jAAAuIwF4pT92AAABBUlEQVR4Xu3VAQkAIBDFUO0fRLCD2RSM8dg12Mbn5trnjo41MAvMtv1gBbb7FhjvW+AC6wZwvn5wgXEDOF4LLjBuAMdrwQXGDeB4LbjAuAEcrwUXGDeA47XgAuMGcLwWXGDcAI7XgguMG8DxWnCBcQM4XgsuMG4Ax2vBBcYN4HgtuMC4ARyvBRcYN4DjteAC4wZwvBZcYNwAjteCC4wbwPFacIFxAzheCy4wbgDHa8EFxg3geC24wLgBHK8FFxg3gOO14ALjBnC8Flxg3ACO14ILjBvA8VpwgXEDOF4LLjBuAMdrwQXGDeB4LbjAuAEcrwUXGDeA47XgAuMGcLwWXGDcAI73ADVez7kdh2y/AAAAAElFTkSuQmCC"
								class="captcha-img"> <img
								src="/documents/d/asset-library-32322/refresh" alt="refresh"
								class="refresh pl-3" id="refresh-captcha-btn">
						</div>
					</div>
				</div>
				<div class="col-md-4">
					<div class="form-group">
						<label for="">Enter Captcha</label>
						<input class="form-control" type="text" name="captcha-solved-text"
									id="captcha-solved-text">
						<span id="captcha-message" class="hide error-text">Please
							enter valid captcha</span> <span id="captcha-success-message"
							class="hide success-text">Verified successfully</span>
					</div>
				</div>
			</div>
			<div class="row">
	            <div class="col-md-4">
		             <div class="form-group"><label for="consultant">Type of Consultant</label>
		              <div class="consultant-box">
		              	<select class="form-control select2" id="consultant" name="consultant" required="">
						<option value="">Select Consultant</option>
						<option value="Internal Consultant">Internal Consultant</option>
						<option value="External Consultant">External Consultant</option>
						</select>  
		              </div> 
	             </div>
	            </div>
           </div>
			<div class="row">
				<div class="col-md-12 text-center">
					<div class="form-group">
						<button class="submit-btn" id="submit-btn"
						onclick="validatingCaptcha()">Submit</button>
					</div>
				</div>
			</div>
		</div>
	</div>
	<div class="user-table">
		<div class="container-fluid">
			<table id="user-list-table" class="display" style="width:100%">
			   <thead>
				   <tr>
					   <th>#</th>
					   <th>Name</th>
					   <th>Department</th>
					   <th>Email</th>
					   <th>Roles</th>
					   <th>Edit</th>
					   <th>Delete</th>
				   </tr>
			   </thead>
			   <tbody id="user-list">
				   <!-- Dynamic content goes here -->
			   </tbody>
		   </table>

		   <input type="hidden" id="captchaToken" name="captchaToken" />
			<div class="modal fade" id="editUserModal" tabindex="-1" aria-labelledby="editUserModalLabel" aria-hidden="true">
				<div class="modal-dialog modal-lg">
					<div class="modal-content">
						<div class="modal-header">
							<img src="" alt="Logo" class="img-fluid">
							<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close">
     							<span aria-hidden="true">&times;</span>
 							</button>
						</div>
						<div class="modal-body">
							<form id="editUserForm">
								<div class="row">
									<div class="col-md-4">
										<div class="form-group">
										<label for="edit-first-name">First Name</label>
										<input type="text" class="form-control" id="edit-first-name" name="edit-first-name" required>
										</div>
									</div>
									<div class="col-md-4">
										<div class="form-group">
										<label for="edit-last-name">Last Name</label>
										<input type="text" class="form-control" id="edit-last-name" name="edit-last-name" required>
										</div>
									</div>
									<div class="col-md-4">
										<div class="form-group">
										<label for="edit-email">Email Address</label>
										<input type="email" class="form-control" id="edit-email" name="edit-email" required>
											<span id="edit-email-validation" class="hide error-text"></span>
										</div>
									</div>
									<div class="col-md-4">
										<div class="form-group">
										<label for="edit-department">Department</label>
										<input type="text" class="form-control" id="edit-department" name="edit-department" required>
										</div>
									</div>
									<div class="col-md-4">
										<div class="form-group">
											<label for="edit-role">Role</label>
											<div class="select-wrapper">
												<select class="form-control select2"
													id="edit-role" name="edit-role" required>
													<option selected disabled>Please Select Role</option>
													<!-- <option value="Admin">Admin</option>
													<option value="Manager">Manager</option>
													<option value="User">User</option>
													<option value="Guest">Guest</option> -->
												</select> 
											</div>
										</div>
									</div>
									<input type="hidden" id="original-role-val" name="original-role-val" />
									<input type="hidden" id="original-email-val" name="original-email-val" />
									<div class="col-md-4">
										<div class="form-group">
											<label for="edit-password">Password</label>
											<div class="password-box">
												<input type="password" class="form-control" id="edit-password" name="edit-password" required>
												<span class="eye-icon" id="toggle-password">
													<i id="eye-icon" class="fa fa-eye"></i>
												</span>
											</div>
										</div>
									</div>
									<div class="col-md-4">
										<div class="form-group">
											<label for="edit-confirm-password">Confirm Password</label>
											<div class="password-box">
												<input type="password" class="form-control" id="edit-confirm-password" name="edit-confirm-password" required>
												<span class="eye-icon" id="toggle-password">
													<i id="eye-icon" class="fa fa-eye"></i>
												</span>
											</div>
											<span
										id="edit-confirm-password-validation" class="hide error-text">Passwords
										do not match</span>
										</div>
									</div>
							 <div class="col-md-4">
				             	<div class="form-group"><label for="edit-consultant">Type of Consultant</label>
				              	<div class="edit-consultant-box">
					              	<select class="form-control select2" id="edit-consultant" name="edit-consultant" required="">
									<option value="">Select Consultant</option>
									<option value="Internal Consultant">Internal Consultant</option>
									<option value="External Consultant">External Consultant</option>
									</select>  
				              </div> 
			              </div>
			            </div>
					</div>
								<input type="hidden" id="edit-user-id" name="edit-user-id" />
							</form>
						</div>
						<div class="modal-footer">
							<button type="button" class="btn close-btn" data-bs-dismiss="modal">Close</button>
							<button type="button" class="btn update-btn" onclick="editUser()">Update</button>
						</div>
					</div>
				</div>
			</div>	
	   </div>
	</div>
	
</section>

<script>
$(document).ready(function() {
	
	settingCaptcha();
	fetchingRole("");
	 $("#user-list-table").DataTable({
	        pageLength: 10,
	        lengthMenu: [5, 10, 20, 50],
	        order: [],
	        autoWidth: false
	    });
	gettingUserList();
	
});
$("#refresh-captcha-btn").on('click', function() {
	settingCaptcha();
});
function settingCaptcha() {
	$.ajax({
		type : "POST",
		url : "${settingCaptachaChallangeUrl}",
		data : {
			"<portlet:namespace/>initiated" : "initiated",
		},
		async : false,
		success : function(data) {
			var captchaBase64 = data.APP_DATA[0]; // Get Base64 image
			var captchaToken = data.APP_DATA[1]; // Get CAPTCHA token
			$('#captchaImage').attr('src',
					'data:image/png;base64,' + captchaBase64);
			$('#captchaToken').val(captchaToken);
		},
		error : function(data) {
		},
	});
}
var captchaFlag = true
function validatingCaptcha() {
	$("#submit-btn").prop('disabled', true);
	solvedText = $('#captcha-solved-text').val();
	captchaToken = $('#captchaToken').val();
	$.ajax({
		type : "POST",
		url : "${challengeVerificationUrl}",
		data : {
			"<portlet:namespace/>solvedText" : solvedText,
			"<portlet:namespace/>captchaToken" : captchaToken,
		},
		success : function(data) {
			var resCode = data.APP_DATA;
			if (resCode !== 204) {
				$("#captcha-message").removeClass("hide");
				$("#captcha-success-message").addClass("hide");
				settingCaptcha();
				captchaFlag = false;
				fieldValidation();
				$("#submit-btn").prop('disabled', false);
			} else {
				captchaFlag = true;
				fieldValidation();
				$("#captcha-message").addClass("hide");
				$("#captcha-success-message").removeClass("hide");
				$("#submit-btn").prop('disabled', false);
			}
		},
		error : function(data) {
		},
	});
}
function addingUser() {
	firstName = $("#first-name").val();
	lastName = $("#last-name").val();
	email = $("#email").val();
	role = $("#role").val();
	password = $("#password").val();
	confirmPassword = $("#confirm-password").val();
	department = $("#department").val();
	consultant = $("#consultant").val();
	$.ajax({
		type : "POST",
		url : "${userDataInfo}",
		data : {
			"<portlet:namespace/>firstName" : firstName,
			"<portlet:namespace/>lastName" : lastName,
			"<portlet:namespace/>email" : email,
			"<portlet:namespace/>role" : role,
			"<portlet:namespace/>password" : password,
			"<portlet:namespace/>confirmPassword" : confirmPassword,
			"<portlet:namespace/>department" : department,
			"<portlet:namespace/>consultant" : consultant,
		},
		async : false,
		success : function(registrationStatus) {
			if (registrationStatus != null) {
				var response=registrationStatus.response;
				console.log("Response of User :"+response);
				if(response=="0"){
					$("#email-validation").addClass("hide");
					Liferay.Util.openToast({message: "User Created Successfully", type: 'success'});
					gettingUserList();
					$("#email-validation").text("");
					$("#first-name").val("");
					$("#last-name").val("");
					$("#email").val("");
					$("#role").val("");
					$("#password").val("");
					$("#confirm-password").val("");
					$("#department").val("");
					$("#captcha-solved-text").val("");
					$("#consultant").val("");
				}else if(response=="1"){
					$("#email-validation").removeClass("hide");
					$("#email-validation").text("Email Id Already Exist");
				}
			}
		},
		error : function(data) {
		},
	});
}
function fetchingRole(type) {
	$.ajax({
		type : "POST",
		url : "${fetchingLiferayRole}",
		data : {
			"<portlet:namespace/>role" : "role",
		},
		async : false,
		success : function(data) {
			debugger;
			var response = data.APP_DATA;
			if(type=="edit"){
				$("#edit-role").empty();
				$("#edit-role").append('<option value="" selected>Select Role</option>'); // Add default option
				$.each(response, function(index, entry) {
					var option = '<option value="' + entry.roles + '">'
							+ entry.roles + '</option>';
					$("#edit-role").append(option);
				});
			}else{
				$("#role").empty();
				$("#role").append('<option value="" selected>Select Role</option>'); // Add default option
				$.each(response, function(index, entry) {
					var option = '<option value="' + entry.roles + '">'
							+ entry.roles + '</option>';
					$("#role").append(option);
				});
			}
			
		},
		error : function(data) {
			console.error("Error fetching roles", data);
		},
	});
}
submit = true;
function fieldValidation() {
	submit = true;
	firstName = $("#first-name").val();
	if (!firstName) {
		$("#first-name-validation").removeClass("hide")
		submit = false;
	} else {
		$("#first-name-validation").addClass("hide")
	}
	lastName = $("#last-name").val();
	if (!lastName) {
		$("#last-name-validation").removeClass("hide")
		submit = false;
	} else {
		$("#last-name-validation").addClass("hide");
	}
	email = $("#email").val();
	if (!email) {
		$("#email-validation").removeClass("hide");
		$("#email-validation").text("Please enter your Email");
		submit = false;
	} else {
		$("#email-validation").addClass("hide");
	}
	password = $("#password").val();
	confirmPassword = $("#confirm-password").val();
	if (!password) {
		$("#password-validation").removeClass("hide");
		submit = false;
	} else {
		$("#password-validation").addClass("hide");
	}

	if (password !== confirmPassword || !confirmPassword) {
		$("#confirm-password-validation").removeClass("hide");
		submit = false;
	} else {
		$("#confirm-password-validation").addClass("hide");
	}

	if (!captchaFlag) {
		submit = false;
	}
	if (submit) {
		addingUser();
	}
}
function gettingUserList() {
	$.ajax({
		type : "POST",
		url : "${gettingUserList}",
		data : {
			"<portlet:namespace/>userList" : "userList",
		},
		async : false,
		success: function (data) {
		    debugger;
		    var response = data.APP_DATA;
		    var table = $("#user-list-table").DataTable();
		    table.clear(); // Clear previous data from DataTable
		    var counter = 1;
		    var reversedArray = response.reverse();

		    $.each(reversedArray, function (index, user) {
		        var roles = "";
		        if (Array.isArray(user.role)) {
		            roles = user.role.map(function (r) {
		                return r.name;
		            }).join(", ");
		        }

		        // Add row to DataTable
		        var rowNode = table.row.add([
		            counter,
		            user.name,
		            user.department || "",
		            user.email,
		            roles,
		            "<button onclick='editRow(this, " + user.userId + ")'>Edit</button>",
		            "<button onclick='deleteUser(" + user.userId + ")'>Delete</button>"
		        ]).draw(false).node(); // Get row reference

		        // Append hidden input to the row (without affecting table columns)
		        $(rowNode).append('<input type="hidden" id="con-val-' + user.userId + '" value="' + (user.conTypeVal || '') + '">');

		        counter++;
		    });
		},

		error : function(data) {
		},
	});
}
async function editRow(button, userId) {
	fetchingRole("edit");
    var row = $(button).closest("tr");
    var fullName = row.find("td:eq(1)").text().trim();
    var firstName = fullName.split(" ")[0];
    var lastName = fullName.split(" ").slice(1).join(" ");
    $('#edit-first-name').val(firstName);
    $('#edit-last-name').val(lastName);
    var department = row.find("td:eq(2)").text().trim();
    var email = row.find("td:eq(3)").text().trim();
    var role = row.find("td:eq(4)").text().trim();
    var consultant = $("#con-val-"+userId).val();
    $("#original-role-val").val(role);
    $("#original-email-val").val(email);
    $('#edit-user-id').val(userId);
    $('#edit-email').val(email);
    $('#edit-department').val(department);
    $('#edit-consultant').val(consultant);
    //$('#edit-role').val(role);
    $('#edit-password').val('');
    $('#edit-confirm-password').val('');
    $('#editUserModal').modal('show');
    var roleArray = role.split(',').map(item => item.trim());
    $('#edit-role').val(roleArray).trigger('change');

}
function editUser(){
		submitEdit = true;
		userId=$('#edit-user-id').val();
		editFirstName= $('#edit-first-name').val();
		editLastName= $('#edit-last-name').val();
		editEmail= $('#edit-email').val();
		editDepartment=  $('#edit-department').val();
		editRole=$('#edit-role').val();
		editConsultant=$('#edit-consultant').val();
	     editPassword= $('#edit-password').val();
	     editConfirmPass=$('#edit-confirm-password').val();
	     originalRole=$('#original-role-val').val();
	     var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
	     editEmail= $('#edit-email').val();
	     confirmedEmail="";
	        if (editEmail && !emailPattern.test(editEmail)) {
	                $("#edit-email-validation").removeClass("hide").text("Invalid email format.");
	                submitEdit = false;
	        } else {
	            $("#edit-email-validation").addClass("hide");
	        }
	        originalEmail= $('#original-email-val').val();
	        if (editEmail !== originalEmail) {
	           confirmedEmail=editEmail;
	        }
            if (editPassword || editConfirmPass) {
            if (!editPassword || !editConfirmPass || editPassword !== editConfirmPass) {
              $("#edit-confirm-password-validation").removeClass("hide");
                submitEdit = false;
             } else {
                  $("#edit-confirm-password-validation").addClass("hide");
                 }
             }
            if(submitEdit){
			$.ajax({
				type : "POST",
				url : "${editUserDetails}",
				data : {
					"<portlet:namespace/>userId" : userId,
					"<portlet:namespace/>editFirstName" : editFirstName,
					"<portlet:namespace/>editLastName" : editLastName,
					"<portlet:namespace/>editEmail" : confirmedEmail,
					"<portlet:namespace/>editDepartment" : editDepartment,
					"<portlet:namespace/>editRole" : editRole,
					"<portlet:namespace/>editPassword" : editPassword,
					"<portlet:namespace/>editConfirmPass" : editConfirmPass,
					"<portlet:namespace/>originalRole" : originalRole,
					"<portlet:namespace/>editConsultant" : editConsultant,

				},
				async:false,
				success : function(data) {
					var response = data.status;
					if(response=="1"){
						Liferay.Util.openToast({message: "User Data Updated Successfully", type: 'success'});	
						gettingUserList();
						$('#editUserModal').modal('hide');
					}else{
						Liferay.Util.openToast({message: "Email id Already Exist", type: 'danger'});
					}
					
				},
				error : function(data) {
				},
			});
		}
}

/* Toggle eye icon */
function togglePasswordVisibility(event) {
  const eyeIcon = event.currentTarget.querySelector("i");
  const passwordInput = event.currentTarget.previousElementSibling;

  if (passwordInput.type === "password") {
    passwordInput.type = "text";
    eyeIcon.classList.remove("fa-eye");
    eyeIcon.classList.add("fa-eye-slash");
  } else {
    passwordInput.type = "password";
    eyeIcon.classList.remove("fa-eye-slash");
    eyeIcon.classList.add("fa-eye");
  }
}

// Attach event listeners to all eye icons dynamically
document.querySelectorAll(".eye-icon").forEach((icon) => {
  icon.addEventListener("click", togglePasswordVisibility);
});
function deleteUser(userId){
       $.ajax({
                 type : "POST",
                 url : "${deleteUser}",
                 data : {
                         "<portlet:namespace/>deleteUserId" : userId,
                 },
                 async:false,
               success : function(data) {
                         var response = data.status;
                         if(response=="0"){
                                 gettingUserList();
                                 Liferay.Util.openToast({message: "User Deleted Successfully", type: 'success'});
                         }else{
                                 Liferay.Util.openToast({message: "Error Occured While Deleting User", type: 'danger'});
                         }
                },
                 error : function(data) {
                 },
         });
 }

</script>
