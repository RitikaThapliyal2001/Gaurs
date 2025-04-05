<style>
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
<div class="form-group wizard-navigation-box">
	<div class="wizard-navigation-box-right">
		<a id="save-continue" href="#" class="btn btn-secondary form-wizard-previous-btn"
			disabled> Previous </a> 
			<a href="#" class="btn btn-success form-wizard-next-btn"> Next </a> 
			<!-- <a href="#" class="btn btn-secondary form-wizard-save-btn"> Save as Draft </a> -->
			 <a href="javascript:;" class="final-submit hide wizard-next-btn" onclick="" id="save-continue">Finish</a>
	</div>
</div>