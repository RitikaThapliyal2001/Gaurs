<portlet:resourceURL var ="saveDataOfAdditionalDetailUrl" id="/save/data/of/additional/detail"></portlet:resourceURL>
<div id="project-creation-additional-detail" class="form-container hide">
    <div class="form-row">
        <div class="form-group col-md-6">
            <label for="name" class="form-label">Apartment Type</label>
            <input type="text" id="apartment-type" class="form-control" placeholder="Apartment Type" required />
        </div>
		<div class="form-group col-md-6">
		    <label for="text" class="form-label" >Location</label>
		    <input type="text" id="location" class="form-control" placeholder="Location" required />
		</div>
    </div>
  <div class="form-row">
        <div class="form-group col-md-6">
            <label for="name" class="form-label">Total Number Of Units</label>
            <input type="text" id="total-number-of-units" class="form-control" placeholder="Total Number Of Units" required />
        </div>
		<div class="form-group col-md-6">
		    <label for="text" class="form-label">Cost</label>
		    <input type="text" id="cost" class="form-control" required />
		</div>
    </div>
  <div class="form-row">
        <div class="form-group col-md-6">
            <label for="name" class="form-label">Total Number Of Floor</label>
            <input type="text" id="total-number-of-floor" class="form-control" placeholder="Total Number Of Floor" required />
        </div>
		<div class="form-group col-md-6">
		    <label for="date" class="form-label">Expected Delivery Date</label>
		    <input type="date" id="expected-delivery-date" class="form-control" required />
		</div>
    </div>
    <button type="button" onclick="saveDataOfProjectCreationAdditionalDetail()" class="btn btn-primary">Submit</button>
</div>
<script>

function saveDataOfProjectCreationAdditionalDetail(){
    var apartmentType = $("#apartment-type").val();
    var location = $("#location").val();
    var totalNumberOfUnits = $("#total-number-of-units").val();
    var cost = $("#cost").val();
    var totalNumberOfFloor = $("#total-number-of-floor").val();
    var expectedDeliveryDate = $("#expected-delivery-date").val();
    $.ajax({
        type: "POST",
        url: "${saveDataOfAdditionalDetailUrl}",
        data: {
            "<portlet:namespace/>apartmentType": apartmentType,
            "<portlet:namespace/>location": location,
            "<portlet:namespace/>totalNumberOfUnits": totalNumberOfUnits,
            "<portlet:namespace/>cost": cost,
            "<portlet:namespace/>totalNumberOfFloor": totalNumberOfFloor,
            "<portlet:namespace/>expectedDeliveryDate": expectedDeliveryDate
        },
        async: false, 
        success: function (data) {
            console.log("Project creation Additional details saved successfully");
            $("#apartment-type").val("");
            $("#location").val("");
            $("#total-number-of-units").val("");
            $("#cost").val("");
            $("#total-number-of-floor").val("");
            $("#expected-delivery-date").val("");
            
        },
        error: function (data) {
        	console.log("Error saving project details: " + data.responseText);
        }
    });
}
</script>