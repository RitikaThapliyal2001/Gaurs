<portlet:resourceURL var ="saveDataOfAdditionalDetailUrl" id="/save/data/of/additional/detail"></portlet:resourceURL>
<style>
.additional-detail-info{
padding: 2rem;
}
.form-group {
            padding: 0 2rem 0 0;
            margin-bottom: 1rem;
        }

        .form-group .form-main-heading {
            font-size: 16px;
            line-height: 20px;
            color: #000000;
            margin-bottom: 8px;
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

        input.form-control:focus,
        textarea.form-control:focus{
            outline: none;
            box-shadow: none;
        }

</style>
<div id="project-creation-additional-detail" class="additional-detail-info hide">
    <div class="container-fluid">
        <div class="row">
            <div class="col-md-6">
                <div class="form-group">
                    <p class="form-main-heading">Apartment Type</p>
                    <input type="text" id="apartment-type" class="form-control" placeholder="Studios">
                </div>
            </div>
            <div class="col-md-6">
                <div class="form-group">
                    <p class="form-main-heading">Location</p>
                    <input type="text" id="location" class="form-control" placeholder="Ajantapuram, Ghaziabad">
                </div>
            </div>
            <div class="col-md-6">
                <div class="form-group">
                    <p class="form-main-heading">Total Number of Units</p>
                    <input type="text" id="total-number-of-units" class="form-control" placeholder="270 Units">
                </div>
            </div>
            <div class="col-md-6">
                <div class="form-group">
                    <p class="form-main-heading">Cost</p>
                    <input type="text" id="cost" class="form-control" placeholder="30.37 Lakhs Onwards">
                </div>
            </div>
            <div class="col-md-6">
                <div class="form-group">
                    <p class="form-main-heading">Total Number of Floor</p>
                    <input type="text" id="total-number-of-floor" class="form-control" placeholder="10">
                </div>
            </div>
            <div class="col-md-4">
                <div class="form-group">
                    <p class="form-main-heading">Expected Delivery Date</p>
                    <input type="date" id="expected-delivery-date" class="form-control"
                        placeholder="Day  /  Month  /   Year">
                </div>
            </div>
        </div>
    </div>
    <!-- <button type="button" onclick="" class="btn btn-primary">Submit</button> -->
</div>
<script>

function saveDataOfProjectCreationAdditionalDetail(){
	debugger;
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