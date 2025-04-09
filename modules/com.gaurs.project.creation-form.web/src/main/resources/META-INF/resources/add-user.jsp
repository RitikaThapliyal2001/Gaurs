<portlet:resourceURL var ="saveTheDataOfAddUserUrl" id="/save/the/data/of/add/user"></portlet:resourceURL>
<portlet:resourceURL var ="userDataGettingUrl" id="/user/data/getting"></portlet:resourceURL>
<portlet:resourceURL var ="deleteUser" id="/delete/user"></portlet:resourceURL>
<fieldset class="wizard-fieldset" id="userFieldset">
<div id="project-creation-add-user">
    <div>
        <div class="row">
            <div class="col-md-5">
                <div class="form-group">
                    <p class="form-main-heading">User Name </p>
                    <input type="text" id="user-name" class="form-control" placeholder="Name">
                </div>
            </div>
            <div class="col-md-5">
                <div class="form-group">
                    <p class="form-main-heading">email</p>
                    <input type="text" id="user-email" class="form-control" mailto:placeholder="ritikathapliyal2001@gmail.com">
                </div>
            </div>
            <div class="col-md-2">
            <div class="form-group">
                <button type="button" onclick="saveTheDataOfAddUser();fetchUserDataInTable();" class="btn btn-primary">Add User</button>
             </div>
            </div>
        </div>
    </div>
<table id="user-list-table" class="display">
    <thead>
        <tr>
            <th>#</th>
            <th>Name</th>
            <th>Email</th>
            <th>Roles</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody></tbody>
</table>


</div>
 <%@ include file="/creation-wizard-button.jsp"%>
</fieldset>
<script>
/*save the data of user detail in the click of Add User button*/

	function saveTheDataOfAddUser() {
		userName = $("#user-name").val();
		userEmail = $("#user-email").val();
		$.ajax({
		type : "POST",
		url : "${saveTheDataOfAddUserUrl}",
		data : {
			"<portlet:namespace/>userName" : userName,
			"<portlet:namespace/>userEmail" : userEmail,
		},
		async : false,
		success : function(data) {
			console.log("Project creation add user data saved successfully");
			$("#user-name").val("");
			$("#user-email").val("");
		},
		error : function(data) {
			console.log("Error saving project details:"+ data.responseText);
		 }
	  });
   }
   
	function fetchUserDataInTable(){
		$.ajax({
			type: "POST",
			url: "${userDataGettingUrl}",
			async: false,
			success: function (data) {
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