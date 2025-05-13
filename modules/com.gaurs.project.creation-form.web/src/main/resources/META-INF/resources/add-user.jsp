<portlet:resourceURL var ="saveTheDataOfAddUserUrl" id="/save/the/data/of/add/user"></portlet:resourceURL>
<portlet:resourceURL var ="userDataGettingUrl" id="/user/data/getting"></portlet:resourceURL>
<portlet:resourceURL var ="deleteUser" id="/delete/user"></portlet:resourceURL>
<fieldset class="wizard-fieldset" id="userFieldset">
	<section class="project-category">
		<div class="form-content">
			<div class="container-fluid">
					<div class="row">
						<div class="col-md-4">
							<div class="form-group position-relative">
								<label for="first-name">User Name</label> 
								<input type="text" class="form-control" id="user-name"
								name="user-name" placeholder="User Name" autocomplete="off"
								aria-autocomplete="list" aria-haspopup="true"
								aria-expanded="false"> <span class="error-text"
									id="userNameError"></span>
								<ul id="username-suggestions"
									class="list-group position-absolute w-100"
									style="z-index: 999; max-height: 150px; overflow-y: auto; background-color: white; border: 1px solid #ccc; padding-left: 0; list-style: none; margin-top: 5px; display: none;"
									aria-labelledby="user-name">
								</ul>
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
			$("#user-name").val("");
			$("#user-email").val("");
			$(".dt-error-message").hide();
            $(".dt-form-group").removeClass('has-error'); 
		},
		error : function(data) {
		 }
	  });
   }
   
	function fetchUserDataInTable(){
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
				var response = data.users;
				var allData=data.allUserData;
				var table = $("#user-list-table").DataTable();
				table.clear();
				var counter = 1;
				var reversedArray = response.reverse();
				$.each(reversedArray, function (index, user) {
					var roles = "";
					if (Array.isArray(user.roles)) {
					  roles = user.roles
					    .filter((role) => role !== "Site Content Reviewer")
					    .join(", ");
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
	
	let allUsers = []; // This will store both name and email
	// When page loads
	document.addEventListener('DOMContentLoaded', function() {
	    const inputField = document.getElementById('user-name');
	    const dropdown = document.getElementById('username-suggestions');
	    
	    // Fetch usernames when input gets focus
	    inputField.addEventListener('focus', function() {
	        if (allUsers.length === 0) {
	            fetchUsers();
	        } else {
	            showSuggestions(allUsers);
	        }
	    });
	    
	    // When user types in the input field
	    inputField.addEventListener('input', function() {
	        const inputValue = this.value.toLowerCase();
	        const filteredUsers = allUsers.filter(user => 
	            user.name.toLowerCase().includes(inputValue)
	        );
	        showSuggestions(filteredUsers);
	    });
	    
	    // Close dropdown when clicking outside
	    document.addEventListener('click', function(e) {
	        if (!e.target.closest('#user-name, #username-suggestions')) {
	            dropdown.style.display = 'none';
	            inputField.setAttribute('aria-expanded', 'false');
	        }
	    });
	});

	// Fetch users from API
	async function fetchUsers() {
	    try {
	        const response = await fetch('http://localhost:8080/o/headless-admin-user/v1.0/user-accounts', {
	            headers: {
	                'Accept': 'application/json',
	                'Authorization': 'Basic ' + btoa('test@liferay.com:test')
	            }
	        });

	        const data = await response.json();
	        allUsers = data.items.map(user => ({
	            name: user.name || '',
	            email: user.emailAddress || ''
	        }));
	        showSuggestions(allUsers); // Show all names initially

	    } catch (err) {
	        console.error('Error:', err);
	        showError();
	    }
	}

	// Show suggestions in dropdown
	function showSuggestions(users) {
	    const dropdown = document.getElementById('username-suggestions');
	    const inputField = document.getElementById('user-name');
	    
	    dropdown.innerHTML = ''; // Clear previous suggestions
	    
	    if (users.length > 0) {
	        users.forEach(user => {
	            const li = document.createElement('li');
	            li.className = 'list-group-item suggestion-item';
	            li.textContent = user.name;
	            li.style.cursor = 'pointer';
	            li.onclick = function() {
	                inputField.value = user.name;
	                // Autofill the email field
	                document.getElementById('user-email').value = user.email;
	                dropdown.style.display = 'none';
	                inputField.setAttribute('aria-expanded', 'false');
	            };
	            dropdown.appendChild(li);
	        });
	        dropdown.style.display = 'block';
	        inputField.setAttribute('aria-expanded', 'true');
	    } else {
	        const li = document.createElement('li');
	        li.className = 'list-group-item';
	        li.textContent = 'No matches found';
	        dropdown.appendChild(li);
	        dropdown.style.display = 'block';
	        inputField.setAttribute('aria-expanded', 'true');
	    }
	}

	// Show error message
	function showError() {
	    const dropdown = document.getElementById('username-suggestions');
	    dropdown.innerHTML = '<li class="list-group-item">Error loading suggestions</li>';
	    dropdown.style.display = 'block';
	}
</script>