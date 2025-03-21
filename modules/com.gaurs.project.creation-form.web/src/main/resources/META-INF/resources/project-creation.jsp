<portlet:resourceURL var ="saveProjectCreationFormDetailUrl" id="/save/project/creation/form/detail"></portlet:resourceURL>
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
            <label for="name" class="form-label">Project Category</label>
            <input type="text" id="project-category" class="form-control" placeholder="Project Title" required />
        </div>
		<div class="form-group col-md-6">
		    <label for="date" class="form-label">Project Expected Delivery Date</label>
		    <input type="date" id="project-expected-delivery-date" class="form-control" required />
		</div>
     </div>
    <div class="form-row">
    <!-- File Upload -->
	    <div class="form-group col-md-12">
	        <label for="file-upload" class="form-label">Upload File</label>
	        <input type="file" id="file-upload" class="form-control" />
	    </div>
    </div>
    <button type="button" onclick="saveProjectCreationFormDetail()" class="btn btn-primary">Submit</button>
</div>
<script>

function saveProjectCreationFormDetail(){
	projectTitle=$("#project-title").val();
	projectDate=$("#project-date").val();
	description=$("#project-desc").val();
	projectCategory=$("#project-category").val();
	expectedDeliveryDate=$("#project-expected-delivery-date").val();
	 $.ajax({
		    type: "POST",
		    url: "${saveProjectCreationFormDetailUrl}",
		    data: {
		      "<portlet:namespace/>projectTitle": projectTitle,
		      "<portlet:namespace/>projectDate": projectDate,
		      "<portlet:namespace/>description": description,
		      "<portlet:namespace/>projectCategory": projectCategory,
		      "<portlet:namespace/>expectedDeliveryDate": expectedDeliveryDate,
		    },
		 	async: false,
		    success: function (data) {
		    },
		    error: function (data) {},
		  });
 }
</script>
