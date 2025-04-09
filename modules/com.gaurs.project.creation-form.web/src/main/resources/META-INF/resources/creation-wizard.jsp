<style>
.wizard-section {
	background-color: #fafaf9;
}

.wizard-section .application-form-upper-title {
	font-weight: 400;
	font-size: 14px;
	line-height: 16px;
	margin-bottom: 5px;
	color: #D5D3D1;
}

.wizard-section .application-form-lower-heading {
	color: #A7A29E;
	font-weight: 900;
	font-size: 12px;
	line-height: 18px;
	text-transform: uppercase;
	margin-bottom: 0;
	/* letter-spacing: 1px; */
	letter-spacing: .5px;
}

.form-wizard {
	color: #888888;
	padding: 30px;
	box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
}

.form-wizard .form-wizard-header {
	text-align: center;
}

.form-wizard .form-wizard-next-btn, .form-wizard .form-wizard-submit {
	background-color: #73BD1B;
	color: #ffffff;
	display: inline-block;
	min-width: 100px;
	min-width: 120px;
	padding: 10px;
	text-align: center;
}

.form-wizard .form-wizard-previous-btn{
	padding: 12px;
	background-color: rgba(40, 37, 36, 0.1);
	border-radius: 4px;
	font-weight: 400;
	font-size: 18px;
	line-height: 18px;
	color: #282524;
	border: 2px solid transparent;
}

.form-wizard .form-wizard-save-btn {
	border-color: #047247;
	background-color: transparent;
	color: #047247;
}

.form-wizard .form-wizard-next-btn {
	background: #73BD1B;
	color: #fff;
	padding: 12px;
	border-radius: 4px;
	border:0;
}

.form-wizard .form-wizard-next-btn:hover, .form-wizard .form-wizard-next-btn:focus,
	.form-wizard .form-wizard-previous-btn:hover, .form-wizard .form-wizard-previous-btn:focus
	{
	color: #ffffff;
	opacity: 1;
	text-decoration: none;
	outline: 0;
    box-shadow: none;
}

.form-wizard .wizard-fieldset {
	display: none;
}

.form-wizard .wizard-fieldset.show {
	display: block;
}

.form-wizard .wizard-form-error {
	display: none;
	background-color: #d70b0b;
	position: absolute;
	left: 0;
	right: 0;
	bottom: 0;
	height: 2px;
	width: 100%;
}

/* .form-wizard .form-group {
	position: relative;
	margin: 25px 0;
} */

.form-wizard .wizard-form-text-label {
	position: absolute;
	left: 10px;
	top: 16px;
	transition: 0.2s linear all;
}

.form-wizard .focus-input .wizard-form-text-label {
	color: #d65470;
	top: -18px;
	transition: 0.2s linear all;
	font-size: 12px;
}

.form-wizard .form-wizard-steps {
	margin: 30px 0;
}

.form-wizard .form-wizard-steps li {
	width: 24%;
	float: left;
	position: relative;
	text-align: left;
}

.form-wizard .form-wizard-steps li::after {
	background-color: #a7a29e2e;
	content: "";
	height: 6px;
	left: -50%;
	position: absolute;
	right: 0;
	top: 87%;
	transform: translateY(-50%);
	width: 100%;
}

.form-wizard .form-wizard-steps li span {
	background-color: #fafaf9;
	border-radius: 50%;
	display: inline-block;
	position: relative;
	text-align: center;
	z-index: 1;
	top: 6px;
	left: -2px;
	width: 20px;
	height: 20px;
	border: 2px solid #a7a29e;
}

.form-wizard .form-wizard-steps li.active span, .form-wizard .form-wizard-steps li.activated span
	{
	background: #FAFAF9;
	border: 2px solid #73BD1B;
}

.form-wizard .form-wizard-steps li.active .application-form-upper-title,
	.form-wizard .form-wizard-steps li.activated .application-form-upper-title
	{
	color: #77716D;
}

.form-wizard .form-wizard-steps li.active .application-form-lower-heading,
	.form-wizard .form-wizard-steps li.activated .application-form-upper-title
	{
	color: #56534F;
}

.form-wizard .form-wizard-steps li.activated .application-form-lower-heading
	{
	text-decoration: underline;
	-webkit-text-decoration-color: #77716D;
	text-decoration-color: #77716D;
	color: #56534F;
}

.form-wizard .form-wizard-steps li.active span {
	background-color: #73BD1B;
}

.form-wizard .form-wizard-steps li.activated::after {
	background-color: #73BD1B;
	left: 0;
	width: 100%;
	border-color: #10AD6F;
}

.form-wizard .form-wizard-steps li.active::after {
	left: 0;
	width: 50%;
	background-color: #73BD1B;
	left: 0;
	width: 50%;
	border-color: #73BD1B;
}

.form-wizard .form-wizard-steps li.activated::after {
	width: 100%;
	border-color: #d65470;
}

.form-wizard .form-wizard-steps li:last-child::after {
	left: -50%;
	width: 150%;
}

.wizard-navigation-box {
	padding-top: 25px;
	display: flex;
	align-items: center;
	justify-content: space-between;
}
.wizard-navigation-box .next-button{
    background: #73BD1B;
    color: #fff;
    border:none;
}
</style>
<section class="project-creation">
	<div class="form-content">
		<div class="container-fluid">
			<div class="row">
				<div class="col-lg-12 col-md-12">
					<div class="form-wizard">
						<div class="form">
							<div class="form-wizard-header">
							   <div class="row">
							      <div class="col-md-12">
								<ul class="list-unstyled form-wizard-steps clearfix">
									<li class="active">
										<p class="application-form-lower-heading">Details</p> <span></span>
									</li>
									<li>
										<p class="application-form-lower-heading">Documents</p> <span></span>
									</li>
									<li class="form-section">
										<p class="application-form-lower-heading">Users</p> <span></span>
									</li>
									<li class="rm supporting-documents">
										<p class="application-form-lower-heading">Additional Details</p>
										<span></span>
									</li>
									<!-- <li class="rm fee-payment">
										<p class="application-form-lower-heading">Reference Document</p>
										<span></span>
									</li> -->
								</ul>
							</div>
						  </div>
						</div>	
							<%@ include file="/project-creation.jsp"%>
							<%@ include file="/documents.jsp"%>
							<%@ include file="/add-user.jsp"%>
							<%@ include file="/project-creation-additional-details.jsp"%>
							<%@ include file="/gaurs-final-submission.jsp"%>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</section>


<script>
/*get category in the previous button*/
function gettingCategorySelectInPreviousbutton(){
	debugger;
	var projectCat1='<%=projectCat%>';
const optionText =projectCat1;
const select = document.getElementById("project-category");

for (let i = 0; i < select.options.length; i++) {
  if (select.options[i].text === optionText) {
    select.selectedIndex = i;
    break;
  }
}}
var nextWizardStep = true;
    jQuery(document).ready(function () {
    	fetchUserDataInTable();
    	$(".form-wizard-previous-btn").css({"opacity":"0.4", "pointer-events":"none", "cursor":"default"});
    	var currentStageForDoc="<%=currentStage%>";
    	var folderId="<%=folderId%>";
    	if (currentStageForDoc != "" || folderId !=0) {
        	showLastFormStep();
        	$("#documents-box").removeClass("hide");
            $("#ProjectCreationFieldset").removeClass('show');
            jQuery('#documentsFieldset').addClass('show');
            $(".form-wizard-previous-btn").css({
                "opacity": "1",
                "pointer-events": "auto",
                "cursor": "pointer",
                "color": "#ffffff",
                "background-color":"#7493EF",
            });
        }
    	
      // click on next button
      jQuery('.form-wizard-next-btn').click(function () {
        var parentFieldset = jQuery(this).parents('.wizard-fieldset');
        var currentActiveStep = jQuery(this).parents('.form-wizard').find('.form-wizard-steps .active')
        if (parentFieldset.is('#ProjectCreationFieldset')) {
        	/*apply check when user click in the previous button then the function will not call if the category and the title are same  */
            var projectTitleToCheck = $("#project-title").val();
        	var projectCategoryToChek = $("#project-category option:selected").text();
        	category='<%=projectCat%>';
        	title='<%=projectTitle%>';
        	if(category!==projectTitleToCheck && title!==projectTitleToCheck){
             saveProjectCreationFormDetail();
        	}
        parentFieldset.find('#documents-box').removeClass("hide");
        if(category &&title){
        	window.location.reload();
        }
        }if(parentFieldset.is('#doumentsFieldset')){
        	jQuery('#userFieldset').addClass('show');
        	new DataTable('#user-list-table', {
    	        columnDefs: [
    	            {
    	                targets: [0],
    	                orderData: [0, 1]
    	            },
    	            {
    	                targets: [1],
    	                orderData: [1, 0]
    	            },
    	            {
    	                targets: [4],
    	                orderData: [4, 0]
    	            }
    	        ]
    	    });
        }if(parentFieldset.is('#userFieldset')){
        	jQuery('#project-creation-additional-detail').addClass('show');
        	jQuery('.form-wizard-modal-btn').removeClass('hide');
        	jQuery('.form-wizard-next-btn').addClass('hide');
        	saveDataOfProjectCreationAdditionalDetail();
        }
        var next = jQuery(this);
        if (nextWizardStep) {
        	$(".form-wizard-previous-btn").css({
        		"opacity": "1",
                "pointer-events": "auto",
                "cursor": "pointer",
                "color": "#ffffff",
                "background-color":"#7493EF",
        	});
          next.parents('.wizard-fieldset').removeClass("show", "400");
          currentActiveStep.removeClass('active').addClass('activated').next().addClass('active', "400");
          next.parents('.wizard-fieldset').next('.wizard-fieldset').addClass("show", "400");
          jQuery(document).find('.wizard-fieldset').each(function () {
            if (jQuery(this).hasClass('show')) {
              var formAtrr = jQuery(this).attr('data-tab-content');
              jQuery(document).find('.form-wizard-steps .form-wizard-step-item').each(function () {
                if (jQuery(this).attr('data-attr') == formAtrr) {
                  jQuery(this).addClass('active');
                  var innerWidth = jQuery(this).innerWidth();
                  var position = jQuery(this).position();
                  jQuery(document).find('.form-wizard-step-move').css({ "left": position.left, "width": innerWidth });
                } else {
                  jQuery(this).removeClass('active');
                }
              });
            }
          });
        }
      });
       //click on previous button
      jQuery('.form-wizard-previous-btn').click(function () {
    	var parentFieldset = jQuery(this).parents('.wizard-fieldset');
    	/* get category in the previous button*/
    	 category='<%=projectCat%>';
         if (parentFieldset.attr('id') === 'documentsFieldset' && category && category.trim() !== '') {
        	        /* gettingCategorySelectInPreviousbutton(); */
        }
        var counter = parseInt(jQuery(".wizard-counter").text());;
        var prev = jQuery(this);
        var currentActiveStep = jQuery(this).parents('.form-wizard').find('.form-wizard-steps .active');
        prev.parents('.wizard-fieldset').removeClass("show", "400");
        prev.parents('.wizard-fieldset').prevAll('.wizard-fieldset').first().addClass("show", "400");
        currentActiveStep.removeClass('active').prev().removeClass('activated').addClass('active', "400");
        /* Handle last step */
        var isNextBtnHidden = jQuery('.form-wizard-next-btn').is('.hide')
        if(isNextBtnHidden){
        	jQuery('.form-wizard-next-btn').removeClass("hide");
        	jQuery('.form-wizard-modal-btn').addClass("hide");
        }
        
        var isFirstStep = prev.parents('.wizard-fieldset').prevAll('.wizard-fieldset').first().is('#ProjectCreationFieldset');
        if(isFirstStep){
        	$(".form-wizard-previous-btn").css({"opacity":"0.4", "pointer-events":"none", "cursor":"default"});
        }
        /* END: Handle last step */
        
        jQuery(document).find('.wizard-fieldset').each(function () {
          if (jQuery(this).hasClass('show')) {
            var formAtrr = jQuery(this).attr('data-tab-content');
            jQuery(document).find('.form-wizard-steps .form-wizard-step-item').each(function () {
              if (jQuery(this).attr('data-attr') == formAtrr) {
                jQuery(this).addClass('active');
                var innerWidth = jQuery(this).innerWidth();
                var position = jQuery(this).position();
                jQuery(document).find('.form-wizard-step-move').css({ "left": position.left, "width": innerWidth });
              } else {
                jQuery(this).removeClass('active');
              }
            });
          }
        });
      }); 
    });
    function finishProject(){
        $('#finishUserModal').modal('show');
      }
    function showLastFormStep(){
    	var currentStage = "<%=currentStage %>";
    	$( ".form-wizard-header .application-form-lower-heading" ).each( function( index, element ){
    	    if($(this).text() == currentStage ){
    	    	$(this).parents("li").addClass("active");
    	    	$(this).parents("li").prevAll().removeClass("active");
    	    	$(this).parents("li").prevAll().addClass("activated");
    	    }
    	});
    	
    	$( ".form-wizard fieldset" ).each( function( index, element ){
            if($(this).attr("name") == currentStage ){
            	$(this).addClass("show");
    	    	$(this).prevAll().removeClass("show");
        	}
    	});
    }
  </script>