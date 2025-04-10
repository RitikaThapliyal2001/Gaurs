<style>
.form-group .wizard-navigation-box-right {
	display: flex;
	text-align: center;
	justify-content: center;
	gap: 15px;
	margin: auto;
}

.form-group .wizard-navigation-box-right a {
	width: 180px;
	padding: 6px;
	font-size: var(--font-size-base);
	border-radius: 8px;
}
.form-wizard .form-wizard-modal-btn{
background-color: var(--primary);
	color: var(--white);
	display: inline-block;
	min-width: 100px;
	min-width: 120px;
	padding: 10px;
	text-align: center;
}

</style>

<div class="form-group wizard-navigation-box">
	<div class="wizard-navigation-box-right">
		<a id="save-continue" href="#" class="btn btn-secondary form-wizard-previous-btn"
			disabled> Previous </a> 
			<a href="#" class="btn btn-success form-wizard-next-btn"> Next </a> 
			<!-- Button trigger modal -->
		<a type="button" class="btn form-wizard-modal-btn hide" onclick="finishProject()" data-toggle="modal"
			data-target="#exampleModal">Finish</a>
	</div>
</div>