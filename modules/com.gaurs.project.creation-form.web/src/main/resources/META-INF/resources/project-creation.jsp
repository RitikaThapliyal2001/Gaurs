<portlet:resourceURL var ="saveProjectCreationFormDetailUrl" id="/save/project/creation/form/detail"></portlet:resourceURL>
<portlet:resourceURL var ="projectCategoryGettingUrl" id="/project/category/get"></portlet:resourceURL>
<div class="form-container">
    <p class="form-title" style="font-size: 24px; font-weight: bold;">Project Creation</p>
    <div class="form-row">
        <div class="form-group col-md-6">
            <label for="name" class="form-label">Project Title</label>
            <input type="text" id="project-title" class="form-control" placeholder="Project Title" required />
        </div>
		<div class="form-group col-md-6">
		    <label for="date" class="form-label">Project Date</label>
		    <input type="date" id="project-date" class="form-control" required />
		</div>
    </div>
    <div class="form-row">
	    <div class="form-group col-md-12">
	        <label for="project-desc" class="form-label">Description</label>
	        <textarea id="project-desc" class="form-control" rows="4" placeholder="Type Something Here...." required></textarea>
	    </div>
    </div>
    <div class="form-row">
       <div class="form-group col-md-6">
    <label for="project-category" class="form-label">Project Category</label>
    <select id="project-category" class="form-control" required>
        <option value="" disabled selected>Select a Category</option>
        <!-- Categories will be populated here dynamically -->
    </select>
</div>

		<div class="form-group col-md-6">
		    <label for="date" class="form-label">Project Expected Delivery Date</label>
		    <input type="date" id="project-expected-delivery-date" class="form-control" required />
		</div>
     </div>
    <button type="button" onclick="saveProjectCreationFormDetail()" class="btn btn-primary">Submit</button>
</div>
<script>

function saveProjectCreationFormDetail(){
    var projectTitle = $("#project-title").val();
    var projectDate = $("#project-date").val();
    var description = $("#project-desc").val();
    var projectCategory = $("#project-category option:selected").text();
    var expectedDeliveryDate = $("#project-expected-delivery-date").val();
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
            console.log("Project details saved successfully");
            $("#project-title").val("");
            $("#project-date").val("");
            $("#project-desc").val("");
            $("#project-expected-delivery-date").val("");
        },
        error: function (data) {
            alert("Error saving project details: " + data.responseText);
        }
    });
}

// This function loads the categories and populates the dropdown
function projectCategoryGetting() {
    $.ajax({
        type: "POST",  // Use POST request
        url: "${projectCategoryGettingUrl}",  // URL to your backend route
        success: function(response) {
            // Parse the response if it's a JSON string
            var parsedData = JSON.parse(response); 
            var reversedArray = parsedData.jsonAray.reverse(); 
            console.log("Reversed categories:", reversedArray);
            // Get the dropdown select element
            var select = $("#project-category");
            // Clear any existing options
            select.empty();
            // Add a default "Select a Category" option
            select.append('<option value="" disabled selected>Select a Category</option>');
            // Loop through the reversed array and add them to the dropdown
            reversedArray.forEach(function(item) {
                // Assuming 'category' is the field you want to display in the dropdown
                var category = item.category || "Unknown Category";  // Replace with the actual key if necessary
                var value = item.value || item.id;  // Use whatever field you want for the value attribute (e.g., `value` or `id`)
                
                // Create the option element
                var option = $('<option>').val(value).text(category);  // Option with value and text
                select.append(option);  // Add option to the dropdown
            });
            
            console.log("Categories populated in dropdown.");
        },
        error: function(xhr, status, error) {
            alert("Error fetching categories: " + xhr.responseText);
        }
    });
}

$(document).ready(function() {
    projectCategoryGetting();
});

</script>