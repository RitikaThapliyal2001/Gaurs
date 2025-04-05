<portlet:resourceURL var ="saveTheDataOfAddUserUrl" id="/save/the/data/of/add/user"></portlet:resourceURL>
<fieldset class="wizard-fieldset" id="userFieldset">
<div id="project-creation-add-user">
    <div class="container-fluid">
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
                <button type="button" onclick="saveTheDataOfAddUser();" class="btn btn-primary">Add User</button>
             </div>
            </div>
        </div>
    </div>
</div>
 <%@ include file="/creation-wizard-button.jsp"%>
</fieldset>
<script>
function saveTheDataOfAddUser(){
	debugger;
	userName=$("#user-name").val();
	userEmail=$("#user-email").val();
    $.ajax({
        type: "POST",
        url: "${saveTheDataOfAddUserUrl}",
        data: {
            "<portlet:namespace/>userName": userName,
            "<portlet:namespace/>userEmail": userEmail,
        },
        async: false, 
        success: function (data) {
        	debugger;
            console.log("Project creation add user data saved successfully");
            $("#user-name").val("");
            $("#user-email").val("");
        },
        error: function (data) {
        	console.log("Error saving project details: " + data.responseText);
        }
    });
}
</script>