<portlet:resourceURL var ="saveDataOfAdditionalDetailUrl" id="/save/data/of/additional/detail"></portlet:resourceURL>
<fieldset id="project-creation-additional-detail" class="wizard-fieldset">
<section class="additional-detail-info">
    <div>
        <div class="row">
            <div class="col-md-6">
                <div class="form-group">
                    <label for="apartment-type">Apartment Type</label>
                    <input type="text" id="apartment-type" class="form-control" placeholder="Studios">
                </div>
            </div>
            <div class="col-md-6">
                <div class="form-group">
                    <label for="location">Location</label>
                    <input type="text" id="location" class="form-control" placeholder="Ajantapuram, Ghaziabad">
                </div>
            </div>
            <div class="col-md-6">
                <div class="form-group">
                    <label for="total-number-units">Total Number of Units</label>
                    <input type="text" id="total-number-of-units" class="form-control" placeholder="270 Units">
                </div>
            </div>
            <div class="col-md-6">
                <div class="form-group">
                    <label for="cost">Cost</label>
                    <input type="text" id="cost" class="form-control" placeholder="30.37 Lakhs Onwards">
                </div>
            </div>
            <div class="col-md-6">
                <div class="form-group">
                    <label for="total-number-floor">Total Number of Floor</label>
                    <input type="text" id="total-number-of-floor" class="form-control" placeholder="10">
                </div>
            </div>
<!--             <div class="col-md-4">
                <div class="form-group">
                    <label for="expected-delivery-date">Expected Delivery Date</label>
                    <input type="date" id="expected-delivery-date" class="form-control"
                        placeholder="Day  /  Month  /   Year">
                </div>
            </div>
 -->        </div>
    </div>
 </section>
 <%@ include file="/creation-wizard-button.jsp"%>
</fieldset>
<script>

function saveDataOfProjectCreationAdditionalDetail(){
    var apartmentType = $("#apartment-type").val();
    var location = $("#location").val();
    var totalNumberOfUnits = $("#total-number-of-units").val();
    var cost = $("#cost").val();
    var totalNumberOfFloor = $("#total-number-of-floor").val();
    var projectTitle = '<%=projectTitle%>';
	var projectCategory = '<%=projectCat%>';

    /* var expectedDeliveryDate = $("#expected-delivery-date").val(); */
    $.ajax({
        type: "POST",
        url: "${saveDataOfAdditionalDetailUrl}",
        data: {
            "<portlet:namespace/>apartmentType": apartmentType,
            "<portlet:namespace/>location": location,
            "<portlet:namespace/>totalNumberOfUnits": totalNumberOfUnits,
            "<portlet:namespace/>cost": cost,
            "<portlet:namespace/>totalNumberOfFloor": totalNumberOfFloor,
            "<portlet:namespace/>projectTitle": projectTitle,
            "<portlet:namespace/>projectCategory": projectCategory,
            /* "<portlet:namespace/>expectedDeliveryDate": expectedDeliveryDate */
        },
        async: false, 
        success: function (data) {
            $("#apartment-type").val("");
            $("#location").val("");
            $("#total-number-of-units").val("");
            $("#cost").val("");
            $("#total-number-of-floor").val("");
            /* $("#expected-delivery-date").val(""); */
            
        },
        error: function (data) {
        }
    });
}
</script> 