<portlet:resourceURL var ="saveTheDataOfAddUserUrl" id="/save/the/data/of/add/user"></portlet:resourceURL>
<portlet:resourceURL var ="userDataGettingUrl" id="/user/data/getting"></portlet:resourceURL>
<portlet:resourceURL var ="deleteUser" id="/delete/user"></portlet:resourceURL>
<fieldset class="wizard-fieldset" id="userFieldset">
	<section class="project-category">
		<div class="form-content">
			<div class="container-fluid">
				<div class="row">
					<div class="col-md-4">
						<div class="form-group">
							<label for="first-name">User Name</label> <input type="text"
								class="form-control" id="user-name" name="user-name"
								placeholder="User Name"> <span class="error-text"
								id="userNameError"></span> <span class="error-text"
								id="errorCategory"></span>
						</div>
					</div>
					<div class="col-md-4">
						<div class="form-group">
							<label for="first-name">Email Address</label> <input type="text"
								class="form-control" id="user-email" name="user-email"
								placeholder="Email Address"> <span class="error-text"
								id="emailError"></span>
						</div>
					</div>
					<div class="col-md-4">
						<div class="form-group mt-2 pt-2 pr-0">
							<button type="button"
								onclick="saveTheDataOfAddUser();fetchUserDataInTable();"
								class="submit-btn">Add User</button>
						</div>
					</div>
				</div>
			</div>
			<div class="container-fluid">
				<div class="user-table data-table-box">
					<table id="user-list-table" class="dt-table display">
						<thead>
							<tr>
								<th>Sr. No.</th>
								<th>Name</th>
								<th>Email</th>
								<th>Roles</th>
								<th>Actions</th>
							</tr>
						</thead>
						<tbody></tbody>
					</table>
				</div>
			</div>
		</div>
	</section>
	<%@ include file="/creation-wizard-button.jsp"%>
</fieldset>
<script>
/*save the data of user detail in the click of Add User button*/

	function saveTheDataOfAddUser() {
		userName = $("#user-name").val();
		userEmail = $("#user-email").val();
		var projectTitle = '<%=projectTitle%>';
		var projectCategory = '<%=projectCat%>';
		var isValid = true;
	    $(".error-text").hide();

	    if (userName === "") {
	        $("#userNameError").text("Please enter a username").show();
	        $("#user-name").closest('.dt-form-group').addClass('has-error');
	        isValid = false;
	    } else {
	        $("#user-name").closest('.dt-form-group').removeClass('has-error');
	    }
	    if (userEmail === "") {
	        $("#emailError").text("Please enter email address").show();
	        $("#user-email").closest('.dt-form-group').addClass('has-error');
	        isValid = false;
	    } else {
	        $("#user-email").closest('.dt-form-group').removeClass('has-error');
	    }
	    if (!isValid) {
	        return; 
	    }
		$.ajax({
		type : "POST",
		url : "${saveTheDataOfAddUserUrl}",
		data : {
			"<portlet:namespace/>userName" : userName,
			"<portlet:namespace/>userEmail" : userEmail,
			"<portlet:namespace/>projectTitle" : projectTitle,
			"<portlet:namespace/>projectCategory" : projectCategory,
		},
		async : false,
		success : function(data) {
			console.log("Project creation add user data saved successfully");
			$("#user-name").val("");
			$("#user-email").val("");
			$(".dt-error-message").hide();
            $(".dt-form-group").removeClass('has-error'); 
		},
		error : function(data) {
			console.log("Error saving project details:"+ data.responseText);
		 }
	  });
   }
   
	function fetchUserDataInTable(){
		debugger;
		$("#documentsFieldset .navigation-bar-secondary").addClass("hide");
        $("#documentsFieldset .container-view").addClass("mx-0");
        $("#documentsFieldset .container-fluid-max-xl").css({"max-width":"100%"});
        var projectTitleInUser = '<%=projectTitle%>';
		var projectCategoryInUSer = '<%=projectCat%>';
		$.ajax({
			type: "POST",
			url: "${userDataGettingUrl}",
			data : {
				"<portlet:namespace/>projectTitle" : projectTitleInUser,
				"<portlet:namespace/>projectCategory" : projectCategoryInUSer,
			},
			async: false,
			success: function (data) {
				debugger;
				var response = data.users;
				var allData=data.allUserData;
				var table = $("#user-list-table").DataTable();
				table.clear();
				var counter = 1;
				var reversedArray = response.reverse();
				$.each(reversedArray, function (index, user) {
					var roles = "";
					if (Array.isArray(user.roles)) {
						roles = user.roles.join(", ");
					}
					   var userId = "";
		                var matchedUser = allData.find(function (item) {
		                    return item.email === user.email && item.name === user.fullName;
		                }); 
 
		                if (matchedUser) {
		                    userId = matchedUser.id;
		                }
 
					var rowNode = table.row.add([
						counter,
						user.fullName,
						user.email,
						roles,
						'<div class="dt-actions">' +
						'<button class="dt-action-btn delete"  onclick="deleteRow(\'' + userId + '\')">' + 
						'<i class="fas fa-trash"></i></button>' +
						'</div>'
					]).draw(false).node();
					counter++;
				});
			},
			error: function (err) {
				console.error("Error fetching user data", err);
			}
		});
	}
	
	function deleteRow(deleteUserId){
		if (deleteUserId === null) return;
       $.ajax({
                 type : "POST",
                 url : "${deleteUser}",
                 data : {
                         "<portlet:namespace/>deleteUserId" : deleteUserId,
                 },
                 async:false,
               success : function(data) {
                	 fetchUserDataInTable();
                     Liferay.Util.openToast({message: "User deleted successfully", type: 'success'});
                },
                 error : function(data) {
                 },
         });
}
 

</script>