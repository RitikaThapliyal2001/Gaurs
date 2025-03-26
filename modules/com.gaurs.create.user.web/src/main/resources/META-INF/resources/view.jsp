<%@ include file="/init.jsp"%>
<portlet:resourceURL var="settingCaptachaChallangeUrl" id="setting/captacha/challange/url"></portlet:resourceURL>
<div class="container-fluid">
	<div class="row">
		<div class="col-md-12">
			<p class="h5 text-center d-block my-4">Registration of User</p>
		</div>
	</div>
	<div class="row">
		<div class="col-md-6">
			<div class="form-group">
				<label for="first-name">First Name*</label>
				<input type="text" class="form-control" id="first-name" name="first-name" required>
				<span id="first-name-validation" class="hide error-text">Please enter First Name</span>
			</div>
		</div>
		<div class="col-md-6">
			<div class="form-group">
				<label for="last-name">Last Name*</label>
				<input type="text" class="form-control" id="last-name" name="last-name" required>
				<span id="last-name-validation" class="hide error-text">Please enter Last Name</span>
			</div>
		</div>
	</div>
	<div class="row">
		<div class="col-md-6">
			<div class="form-group">
				<label for="email">Email*</label>
				<input type="email" class="form-control" id="email" name="email" required>
				<span id="email-validation" class="hide error-text">Please enter valid Email</span>
			</div>
		</div>
		<div class="col-md-6">
			<div class="form-group">
				<label for="role">Role*</label>
				<select class="form-control" id="role" name="role" required>
					<option value="">-- Select Role --</option>
					<option value="Admin">Admin</option>
					<option value="Manager">Manager</option>
					<option value="User">User</option>
					<option value="Guest">Guest</option>
				</select>
				<span id="role-validation" class="hide error-text">Please select a Role</span>
			</div>
		</div>
	</div>
	<div class="row">
		<div class="col-md-6">
			<div class="form-group">
				<label for="">Enter Captcha<span class="required">*</span></label>
				<div class="row">
					<div class="col-md-6">
						<div class="captcha-images">
							<img id="captchaImage" alt="captcha" src="data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAHgAAABECAYAAABK3PEEAAAACXBIWXMAAC4jAAAuIwF4pT92AAABBUlEQVR4Xu3VAQkAIBDFUO0fRLCD2RSM8dg12Mbn5trnjo41MAvMtv1gBbb7FhjvW+AC6wZwvn5wgXEDOF4LLjBuAMdrwQXGDeB4LbjAuAEcrwUXGDeA47XgAuMGcLwWXGDcAI7XgguMG8DxWnCBcQM4XgsuMG4Ax2vBBcYN4HgtuMC4ARyvBRcYN4DjteAC4wZwvBZcYNwAjteCC4wbwPFacIFxAzheCy4wbgDHa8EFxg3geC24wLgBHK8FFxg3gOO14ALjBnC8Flxg3ACO14ILjBvA8VpwgXEDOF4LLjBuAMdrwQXGDeB4LbjAuAEcrwUXGDeA47XgAuMGcLwWXGDcAI73ADVez7kdh2y/AAAAAElFTkSuQmCC" class="captcha">
							<img src="/documents/d/asset-library-32643/refresh" alt="refresh" class="refresh" id="refresh-captcha-btn">
						</div>
					</div>
					<div class="col-md-6">
						<input class="form-control" type="text" name="captcha-solved-text" id="captcha-solved-text">
					</div>
				</div>
				<span id="captcha-message" class="hide error-text">Please enter valid captcha</span>
				<span id="captcha-success-message" class="hide success-text">Verified successfully</span>
			</div>
		</div>
	</div>
	<div class="row mt-4">
		<div class="col-md-12 text-center">
			<button type="submit" class="btn btn-primary px-4">Submit</button>
		</div>
	</div>
</div>
<script>
$(document).ready(function () {
	settingCaptcha();
});
function settingCaptcha(){
	
}
function validatingCaptcha(){
	
}
function settingCaptcha(){
	$.ajax({
		type: "POST",
		url: "${settingCaptachaChallangeUrl}",
		data: {
			"<portlet:namespace/>initiated": "initiated",
		},
		async: false,
		success: function (data) {
			var captchaBase64 = data.APP_DATA[0]; // Get Base64 image
            var captchaToken = data.APP_DATA[1]; // Get CAPTCHA token
			  $('#captchaImage').attr('src', 'data:image/png;base64,' + captchaBase64);
			  $('#captchaToken').val(captchaToken);
			},
		error: function (data) {
		},
	});
}
function userData(){
	firstName=$("#first-name").val();
	lastName=$("#last-name").val();
	email=$("#email").val();
	role=$("#role").val();
	$.ajax({
		type: "POST",
		url: "${userDataInfo}",
		data: {
			"<portlet:namespace/>firstName": "firstName",
			"<portlet:namespace/>lastName": "lastName",
			"<portlet:namespace/>email": "email",
			"<portlet:namespace/>role": "role",
		},
		async: false,
		success: function (data) {
			},
		error: function (data) {
		},
	});
}
</script>
