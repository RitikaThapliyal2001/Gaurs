<portlet:resourceURL var ="saveProjectCreationFormDetailUrl" id="/save/project/creation/form/detail"></portlet:resourceURL>
<portlet:resourceURL var ="projectCategoryGettingUrl" id="/project/category/get"></portlet:resourceURL>
<portlet:resourceURL var ="projectsDataGettingUrl" id="/project/data/get"></portlet:resourceURL>
<portlet:resourceURL var ="downloadDocStructureUrl" id="/download/Doc/Structure"></portlet:resourceURL>
<!-- <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script> -->

<!-- <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script> -->
<style>
.project-creation-info {
	padding: 2rem;
}

.project-creation-info .form-title {
	color: #000000;
	font-weight: 600;
	font-size: 20px;
	line-height: 44px;
	margin-bottom: 10px;
}

.form-group {
	padding: 0 2rem 0 0;
	margin-bottom: 1rem;
}

.form-group .form-main-heading {
	font-size: 16px;
	line-height: 20px;
	color: #000000;
	font-weight: 600;
}

.form-group .form-control {
	background: transparent;
	border: 1px solid #EFEFEF;
	border-radius: 8px;
	font-weight: 500;
	padding: 24px 12px;
	font-size: 14px;
	color: #4D4D4D;
}

input.form-control:focus, textarea.form-control:focus, select.form-control:focus
	{
	outline: none;
	box-shadow: none;
}

.select-wrapper::after {
	content: "";
	position: absolute;
	right: 20px;
	top: 50%;
	width: 8px;
	height: 8px;
	border-left: 2px solid #272833;
	border-bottom: 2px solid #272833;
	transform: translateY(-50%) rotate(-45deg);
	pointer-events: none;
}

.select-wrapper {
	position: relative;
	display: inline-block;
	width: 100%;
}

.form-control.focus, .form-control:focus-visible, select.form-control:focus-visible
	{
	background: transparent;
	border: 1px solid #EFEFEF;
	box-shadow: none;
}
</style>
 <section class="project-creation-section">
        <div class="project-creation-info" id="project-creation">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-md-12">
                        <p class="form-title">Project Creation</p>
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <p class="form-main-heading">Project Title</p>
                            <input type="text" id="project-title" class="form-control"
                                placeholder="Project Title">
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="form-group">
                            <p class="form-main-heading">Project Date</p>
                            <input type="date" id="project-date" class="form-control"
                                placeholder="Day  /  Month  /   Year">
                        </div>
                    </div>
                    <div class="col-md-12">
                        <div class="form-group">
                            <p class="form-main-heading">Description</p>
                            <textarea rows="3" id="project-desc" class="form-control"
                                maxlength="255" placeholder="Description"></textarea>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="form-group">
                            <p class="form-main-heading">Project Category</p>
                            <div class="select-wrapper">
                               <!--  <select class="form-control select2" id="project-category"
                                    name="project-category" placeholder="Project Category">
                                    <option value="" selected="">Project Category</option>
                                    <option value="Residential">Residential</option>
                                    <option value="Premium">Premium</option>
                                    <option value="Commercial">Commercial</option>
                                    <option value="Retail">Retail</option>
                                    <option value="Town Shipe">Town Shipe</option>
                                    <option value="Luxury">Luxury</option>
                                </select> -->
							<select id="project-category" class="form-control select2"  name="project-category" placeholder="Project Category" required>
								<option value="" disabled selected>Select a Category</option>
							</select>
						</div>
                        </div>
                    </div>
                    
                    <div class="col-md-4">
                        <div class="form-group">
                            <p class="form-main-heading">Project Expected Delivery Date</p>
                            <input type="date" id="project-expected-delivery-date"
                                class="form-control" placeholder="">
                        </div>
                    </div>
                </div>
            </div>
<!--             <button type="button" onclick="saveProjectCreationFormDetail()" class="btn btn-primary">Submit</button>
 -->        </div>
    </section>

 <table id="project-list-table" class="hide" style="width:100%">
        <thead>
            <tr>
                <th>Project Id</th>
                <th>Project Name</th>
                <th>Category</th>
                <th>Start Date</th>
                <th>End Date</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody id="project-list">
            <!-- Dynamic content goes here -->
        </tbody>
 </table>
<script>

function saveProjectCreationFormDetail(){
	debugger;
    var projectTitle = $("#project-title").val();
    var projectDate = $("#project-date").val();
    var description = $("#project-desc").val();
    var projectCategory = $("#project-category option:selected").text();
    var expectedDeliveryDate = $("#project-expected-delivery-date").val();
    submitForm=true;
	if(!projectTitle){
		$("#projectTitleValidation").removeClass("hide");
		$("#project-title").focus();
		submitForm= false;
	}else{
		$("#projectTitleValidation").addClass("hide");
	}
	if(submitForm){
    $.ajax({
        type: "POST",
        url: "${saveProjectCreationFormDetailUrl}",
        data: {
            "<portlet:namespace/>projectTitle": projectTitle,
            "<portlet:namespace/>projectDate": projectDate,
            "<portlet:namespace/>description": description,
            "<portlet:namespace/>projectCategory": projectCategory,
            "<portlet:namespace/>expectedDeliveryDate": expectedDeliveryDate
        },
        async: false, 
        success: function (data) {
        	debugger;
        	var result = data.APP_DATA;
         projectCategory=result.projectCategory;
         projectTitle=result.projectTitle;
         folderId=result.folderId;
            console.log("Project details saved successfully");
            $("#project-title").val("");
            $("#project-date").val("");
            $("#project-desc").val("");
            $("#project-expected-delivery-date").val("");
            window.location.replace("/project-creation?folderId=" + folderId+"&_current_stage=Documents");
 
        },
        error: function (data) {
            alert("Error saving project details: " + data.responseText);
        }
    });}
}

// This function loads the categories and populates the dropdown
function projectCategoryGetting() {
    $.ajax({
        type: "POST",  // Use POST request
        url: "${projectCategoryGettingUrl}",  // URL to your backend route
        success: function(response) {
            // Parse the response if it's a JSON string
            var parsedData = JSON.parse(response); 

            // Backend se correct key: "jsonArray" (not "jsonAray")
            var reversedArray = parsedData.jsonArray.reverse(); 

            console.log("Reversed categories:", reversedArray);

            // Get the dropdown select element
            var select = $("#project-category");
            // Clear any existing options
            select.empty();
            // Add a default "Select a Category" option
            select.append('<option value="" disabled selected>Select a Category</option>');

            // Loop through the reversed array and add them to the dropdown
            reversedArray.forEach(function(item) {
                // Backend se category ka correct key check karlo (e.g., "name" ya "category")
                var category = item.name || item.category || "Unknown Category";  
                var value = item.id || item.value;  

                // Create the option element
                var option = $('<option>').val(value).text(category);  
                select.append(option);  
            });

            console.log("Categories populated in dropdown.");
        },
        error: function(xhr, status, error) {
            alert("Error fetching categories: " + xhr.responseText);
        }
    });
}

function fetchProjectsDataInTable() {
    $.ajax({
        type: "POST",
        url: "${projectsDataGettingUrl}",
        success: function(response) {
            var parsedData = JSON.parse(response);
            var reversedArray = parsedData.jsonArray.reverse();
            var table = $("#project-list-table").DataTable();

            table.clear(); 

            $.each(reversedArray, function (index, project) {
                var category = project.projectCategory ? String(project.projectCategory) : "Not Available";
                var title = project.projectTitle ? String(project.projectTitle) : "Not Available";
                var projectExpectedDeliveryDate = project.projectExpectedDeliveryDate ? formatDate(project.projectExpectedDeliveryDate) : "Not Available";
                var projectId = project.id ? String(project.id) : "Not Available";
                var projectCategory = project.projectCategory ? String(project.projectCategory) : "Not Available";
                var dateCreated = project.dateCreated ? formatDate(project.dateCreated) : "Not Available";
                
                var rowNode = table.row.add([
                    projectId,
                    title,
                    category,
                    dateCreated,
                    projectExpectedDeliveryDate,
                    projectCategory,
                    '<button class="btn btn-primary download-btn">Download</button>'
                ]).draw(false).node();
                $(rowNode).find(".download-btn")
                    .attr("data-id", projectId)
                    .attr("data-category", category)
                    .attr("data-title", title);
            });

            console.log("Data loaded successfully:", reversedArray);
        },
        error: function(xhr, status, error) {
            console.error("Error fetching projects:", error);
        }
    });
}
function formatDate(dateString) {
    // Ensure the dateString is not empty or undefined
    if (!dateString) {
        console.error("Invalid date string:", dateString);  
        return "Invalid Date";  // Return a fallback for empty or invalid date
    }
    // Split the date string at the 'T' and return only the date part (before the 'T')
    var dateParts = dateString.split('T');
    // If there's a valid date part, return it
    if (dateParts.length > 0) {
        return dateParts[0];  // Return only the date (e.g., "2025-03-28")
    } else {
        console.error("Invalid date format:", dateString);
        return "Invalid Date";  // Fallback in case the string doesn't match the expected format
    }
}


$(document).on("click", ".download-btn", function() {
    var projectId = $(this).attr("data-id");
    var projectCategory = $(this).attr("data-category");
    var projectTitle = $(this).attr("data-title");

    // Backend se ZIP file download karne ke liye direct URL request
    window.location.href = "${downloadDocStructureUrl}?" +
        "<portlet:namespace/>projectId=" + encodeURIComponent(projectId) + "&" +
        "<portlet:namespace/>projectCategory=" + encodeURIComponent(projectCategory) + "&" +
        "<portlet:namespace/>projectTitle=" + encodeURIComponent(projectTitle);
});




$(document).ready(function() {
    projectCategoryGetting();
    fetchProjectsDataInTable();
   /*  $("#project-list-table").DataTable({
        pageLength: 10,
        lengthMenu: [5, 10, 20, 50],
        order: [],
        autoWidth: false
    }); */
});

</script>