<%@page import="com.liferay.portal.kernel.util.WebKeys"%>
<%@page import="com.liferay.portal.kernel.theme.ThemeDisplay"%>
<%@page import="com.liferay.portal.kernel.util.Validator"%>
<portlet:resourceURL var ="saveProjectCreationFormDetailUrl" id="/save/project/creation/form/detail"></portlet:resourceURL>
<portlet:resourceURL var ="projectCategoryGettingUrl" id="/project/category/get"></portlet:resourceURL>
<portlet:resourceURL var ="projectsDataGettingUrl" id="/project/data/get"></portlet:resourceURL>
<portlet:resourceURL var ="downloadDocStructureUrl" id="/download/Doc/Structure"></portlet:resourceURL>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<!-- DataTables CSS -->
<link rel="stylesheet" href="https://cdn.datatables.net/2.2.2/css/dataTables.dataTables.css">
<!-- DataTables CDN -->
<script src="https://cdn.datatables.net/2.2.2/js/dataTables.js"></script> 
<%
ThemeDisplay themeDisplay1 = (ThemeDisplay)request.getAttribute(WebKeys.THEME_DISPLAY);
String userName = themeDisplay1.getUser().getFullName();
%>
<fieldset class="wizard-fieldset show" id="ProjectCreationFieldset">	
 <section class="project-creation-section">
        <div class="project-creation-info" id="project-creation">
            <div>
                <div class="row">
                    <div class="col-md-12">
                       <h3 class="dashboard-title mb-4">Project Creation</h3>
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="project-title">Project Title</label>
                            <input type="text" id="project-title" class="form-control"
                                placeholder="Project Title" value="<%=Validator.isNotNull(projectTitle)?projectTitle:""%>">
                                <span id="projectTitleValidation" class="hide error-text">Please enter the project title</span>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="form-group">
                            <label for="project-date">Project Date</label>
                            <input type="date" id="project-date" class="form-control"
                                placeholder="Day  /  Month  /   Year" value="<%=Validator.isNotNull(projectDate)?projectDate:""%>">
                        </div>
                    </div>
                    <div class="col-md-12">
                        <div class="form-group">
                            <label for="description">Description</label>
                            <textarea rows="3" id="project-desc" class="form-control"
                                maxlength="255" placeholder="Description"><%=Validator.isNotNull(projectDesc)?projectDesc:""%></textarea>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="project-category">Project Category</label>
                            <div class="select-wrapper">
							<select id="project-category" class="form-control select2"  name="project-category" placeholder="Project Category" required>
								<option value="" disabled selected>Select a Category</option>
							</select>
							<span id="projectCategoryValidation" class="hide error-text">Please select a project category</span>	
						</div>
                        </div>
                    </div>
                    
                    <div class="col-md-4">
                        <div class="form-group">
                            <label for="project-expected-delivery-date">Project Expected Delivery Date</label>
                            <input type="date" id="project-expected-delivery-date"
                                class="form-control" placeholder="" value="<%=Validator.isNotNull(projectExpecDelDate)?projectExpecDelDate:""%>">
                        </div>
                    </div>
                </div>
            </div>
        </div>
         <!--  button -->
		<div class="form-group wizard-navigation-box">
			<div class="wizard-navigation-box-right">
				<a id="save-continue" href="#"
					class="btn btn-secondary form-wizard-previous-btn" disabled>Previous </a> 
					<a href="#" class="btn btn-success next-button" id="project-next-button" onclick="callingFirstFunctionInTheBasisOFCondition('<%=projectTitle%>','<%=projectCat%>');">Next </a>
			</div>
		</div>
        <%-- <%@ include file="/creation-wizard-button.jsp"%> --%>
    </section>
</fieldset>    
<script>
function callingFirstFunctionInTheBasisOFCondition(projectTitle, projectCat){
    var projectTitleForm = $("#project-title").val();
    var projectCategoryForm = $("#project-category option:selected").text();
        if(projectTitle && projectCat && projectTitleForm != projectTitle && projectCategoryForm != projectCat) {
           saveProjectCreationFormDetail();
        }else if(projectTitle == "" && projectCat == "") {
              saveProjectCreationFormDetail();
        }else {
            window.location.reload();
       }
    }

function saveProjectCreationFormDetail(){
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
	if (!projectCategory || projectCategory === "Select a Category") {
        $("#projectCategoryValidation").removeClass("hide");
        $("#project-category").focus();
        submitForm = false;
    } else {
        $("#projectCategoryValidation").addClass("hide");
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
        	var result = data.APP_DATA;
        	projectTitle=result.projectTitle;
        	projectDate=result.projectDate;
        	description=result.description;
            projectCategory=result.projectCategory;
            projectExpectedDeliveryDate=result.expectedDeliveryDate;
         folderId=result.folderId;
            $("#project-title").val("");
            $("#project-date").val("");
            $("#project-desc").val("");
            $("#project-expected-delivery-date").val("");
            window.location.replace("/group/admin-portal/project-creation?folderId="+folderId+"&_current_stage=Documents"+"&_com_gaurs_project_creation_form_web_ComGaursProjectCreationFormWebPortlet_data="+projectTitle+"*"+projectDate+"*"+description+"*"+projectCategory+"*"+projectExpectedDeliveryDate);
        },
        error: function (data) {
            alert("Error saving project details: " + data.responseText);
        }
    });}
}

// This function loads the categories and populates the dropdown
function projectCategoryGetting() {
    $.ajax({
        type: "POST",
        url: "${projectCategoryGettingUrl}",  // URL to your backend route
        success: function(response) {
            // Parse the response if it's a JSON string
            var parsedData = JSON.parse(response); 

            var reversedArray = parsedData.jsonArray.reverse(); 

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
        },
        error: function(xhr, status, error) {
            alert("Error fetching categories: " + xhr.responseText);
        }
    });
}

function fetchProjectsDataInTable() {
    var currentUserName = Liferay.ThemeDisplay.getUserName(); 
    var currentUserEmail = Liferay.ThemeDisplay.getUserEmailAddress(); 

    $.ajax({
        type: "POST",
        url: "${projectsDataGettingUrl}",
        success: function(response) {
            var parsedData = typeof response === "string" ? JSON.parse(response) : response;
            var projects = parsedData.jsonArray.reverse();
            var users = parsedData.jsonResponse.reverse();
            var isGaurAdmin = parsedData.isGaurAdmin;
            var consultantType = parsedData.consultantType; // Now used here

            var hideDownload = consultantType === "External Consultant";

            var table = $("#project-list-table").DataTable();
            if (hideDownload) {
                table.column(6).visible(false);
            } else {
                table.column(6).visible(true);
            }
            table.clear();

            var matchedCount = 0;

            if (isGaurAdmin) {
                // Show all projects for Gaur Admin
                projects.forEach(project => {
                    addProjectToTable(project, table, false); // Gaur Admin sees downloads
                    matchedCount++;
                });
            } else {
                // Filter by current user
                var userProjectKeys = users
                    .filter(userInfo => userInfo.name === currentUserName && userInfo.email === currentUserEmail)
                    .map(userInfo => userInfo.projectTitle + "|" + userInfo.projectCategory);

                projects.forEach(project => {
                    var title = project.projectTitle ? String(project.projectTitle) : "Not Available";
                    var category = project.projectCategory ? String(project.projectCategory) : "Not Available";
                    var projectKey = title + "|" + category;

                    if (userProjectKeys.includes(projectKey)) {
                        addProjectToTable(project, table, hideDownload);
                        matchedCount++;
                    }
                });
            }

            if (matchedCount === 0) {
                return;
            }
        },
        error: function(xhr, status, error) {
            console.error("Failed to fetch project data:", error);
        }
    });

    function addProjectToTable(project, table, hideDownload) {
    	var userName = '<%= userName %>';
        var title = project.projectTitle ? String(project.projectTitle) : "Not Available";
        var category = project.projectCategory ? String(project.projectCategory) : "Not Available";
        var projectExpectedDeliveryDate = project.projectExpectedDeliveryDate ? formatDate(project.projectExpectedDeliveryDate) : "Not Available";
        var projectId = project.id ? String(project.id) : "Not Available";
        var dateCreated = project.dateCreated ? formatDate(project.dateCreated) : "Not Available";
        
        
        var projectUrl = '';
        if (userName === 'Gaurs Admin' || userName === 'Kaushik Modi') {
            projectUrl = '/group/admin-portal/project-dashboard?projectTitle=' + encodeURIComponent(title) +
                         '&projectCategory=' + encodeURIComponent(category);
        } else {
            projectUrl = '/group/guest/project-dashboard?projectTitle=' + encodeURIComponent(title) +
                         '&projectCategory=' + encodeURIComponent(category);
        }


        var downloadButton = hideDownload 
            ? '' 
            : '<button class="dt-action-btn edit download-btn"><i class="fa fa-download"></i></button>';

        var rowNode = table.row.add([
            projectId,
            '<a href="' + projectUrl + '">' + title + '</a>',  // no target="_blank"
            category,
            dateCreated,
            projectExpectedDeliveryDate,
            'In-Progress',
            downloadButton
        ]).draw(false).node();

        if (!hideDownload) {
            $(rowNode).find(".download-btn")
                .attr("data-id", projectId)
                .attr("data-category", category)
                .attr("data-title", title);
        }
    }
}


function formatDate(dateString) {
    // Ensure the dateString is not empty or undefined
    if (!dateString) {
        return "Invalid Date";  // Return a fallback for empty or invalid date
    }
    // Split the date string at the 'T' and return only the date part (before the 'T')
    var dateParts = dateString.split('T');
    // If there's a valid date part, return it
    if (dateParts.length > 0) {
        return dateParts[0];  // Return only the date (e.g., "2025-03-28")
    } else {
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
});

</script>