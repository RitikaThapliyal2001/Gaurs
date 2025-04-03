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
}

.form-wizard .form-wizard-header {
	text-align: center;
}

.form-wizard .form-wizard-next-btn, .form-wizard .form-wizard-submit {
	background-color: #d65470;
	color: #ffffff;
	display: inline-block;
	min-width: 100px;
	min-width: 120px;
	padding: 10px;
	text-align: center;
}

.form-wizard .form-wizard-previous-btn, .form-wizard .form-wizard-save-btn,
	.form-wizard .form-wizard-save-btn {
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
	background: #047247;
	opacity: .4;
	color: #fff;
	padding: 12px;
	border: 2px solid #047247;
	border-radius: 4px;
}

.form-wizard .form-wizard-next-btn:hover, .form-wizard .form-wizard-next-btn:focus,
	.form-wizard .form-wizard-previous-btn:hover, .form-wizard .form-wizard-previous-btn:focus,
	.form-wizard .form-wizard-submit:hover, .form-wizard .form-wizard-submit:focus
	{
	color: #ffffff;
	opacity: 0.6;
	text-decoration: none;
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

.form-wizard .form-group {
	position: relative;
	margin: 25px 0;
}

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
	width: 20%;
	float: left;
	position: relative;
	text-align: left;
}

.form-wizard .form-wizard-steps li::after {
	content: "";
	height: 6px;
	left: -50%;
	position: absolute;
	right: 0;
	top: 90%;
	transform: translateY(-50%);
	width: 100%;
	background-color: #A7A29E;
	content: "";
	height: 2px;
	left: -50%;
	position: absolute;
	right: 0;
	top: 90%;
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
	width: 10px;
	height: 10px;
	border: 2px solid #a7a29e;
}

.form-wizard .form-wizard-steps li.active span, .form-wizard .form-wizard-steps li.activated span
	{
	background: #FAFAF9;
	border: 2px solid #10AD6F;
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
	background-color: #10AD6F;
}

.form-wizard .form-wizard-steps li.activated::after {
	background-color: #10AD6F;
	left: 0;
	width: 100%;
	border-color: #10AD6F;
}

.form-wizard .form-wizard-steps li.active::after {
	left: 0;
	width: 50%;
	background-color: #10AD6F;
	left: 0;
	width: 50%;
	border-color: #10AD6F;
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

/* label {
	font-weight: bold;
}

input[type="text"] {
	flex: 1;
	padding: 8px;
	border: 1px solid #ccc;
	border-radius: 4px;
}

button {
	background-color: #4caf50;
	color: white;
	border: none;
	padding: 8px 16px;
	border-radius: 4px;
	cursor: pointer;
}

button:hover {
	background-color: #45a049;
} */

/* button css */
.form-group .wizard-navigation-box-right {
	display: flex;
	text-align: center;
	justify-content: center;
	gap: 40px;
	margin: auto;
}

.form-group .wizard-navigation-box-right a {
	width: 180px;
	padding: 6px;
	font-size: 16px;
	border-radius: 8px;
}
</style>
<div class="container">
	<div class="row">
		<div class="col-lg-12 col-md-12">
			<div class="form-wizard">
				<form action="" method="post" role="form">
					<div class="form-wizard-header">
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
							<li class="rm fee-payment">
								<p class="application-form-lower-heading">Reference Document</p>
								<span></span>
							</li>
						</ul>
					</div>
					<%@ include file="/project-creation.jsp"%>
					<%@ include file="/project-creation-additional-details.jsp"%>
					<%@ include file="/documents.jsp"%>
					<%@ include file="/creation-wizard-button.jsp"%>
				</form>
			</div>
		</div>
	</div>
</div>

<script>
    jQuery(document).ready(function () {
    	  debugger;
    	var currentStageForDoc="<%=currentStage%>";
    	var folderId="<%=folderId%>";
    	if (currentStageForDoc != "" || folderId !=0) {
        	showLastFormStep();
        	$("#documents-box").removeClass("hide");
            $(".project-creation-section").addClass('hide');
        }
    	
    	// click on previous button
    	
    /* 	jQuery('.form-wizard-previous-btn').click(function () {
    		debugger;
    		currentStage= $(".form-wizard-header li.active .application-form-lower-heading").html();
    		if(currentStage=="Details"){
            	$("#previousButton").css({
            	    "opacity": "0.4",
            	    "pointer-events": "none",
            	    "cursor": "default"
            	});
    	}
    	}); */
      // click on next button
      jQuery('.form-wizard-next-btn').click(function () {
    	  debugger;
        // alert("hello")
        currentStage= $(".form-wizard-header li.active .application-form-lower-heading").html();
        if(currentStage=="Details"){
        /* 	$("#previousButton").css({
        	    "opacity": "0.4",
        	    "pointer-events": "none",
        	    "cursor": "default"
        	});
 */
        	
        //has to hide other forms	
        
        	saveProjectCreationFormDetail();
        }else  if(currentStage=="Documents"){
        	$("#documents-box").addClass("hide");
        //has to hide other forms	
        	
        }else  if(currentStage=="Users"){
        	$("#documents-box").addClass("hide");
        	$("#project-creation-additional-detail").removeClass("hide");
        //has to hide other forms	
        	
        }else  if(currentStage=="Additional Details"){
        	saveDataOfProjectCreationAdditionalDetail();
        	$("#project-creation-additional-detail").addClass("hide");
        //has to hide other forms	
        	
        }else  if(currentStage=="Reference Document"){
        //has to hide other forms	
        	
        }
        var parentFieldset = jQuery(this).parents('.wizard-fieldset');
        var currentActiveStep = jQuery(this).parents('.form-wizard').find('.form-wizard-steps .active');
        var next = jQuery(this);
        var nextWizardStep = true;
        // parentFieldset.find('.wizard-required').each(function(){
        // 	var thisValue = jQuery(this).val();
        // 		jQuery(this).siblings(".wizard-form-error").slideUp();
        // });

        if (nextWizardStep) {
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
        var counter = parseInt(jQuery(".wizard-counter").text());;
        var prev = jQuery(this);
        var currentActiveStep = jQuery(this).parents('.form-wizard').find('.form-wizard-steps .active');
        prev.parents('.wizard-fieldset').removeClass("show", "400");
        prev.parents('.wizard-fieldset').prev('.wizard-fieldset').addClass("show", "400");
        currentActiveStep.removeClass('active').prev().removeClass('activated').addClass('active', "400");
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