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
.form-wizard .form-wizard-modal-btn{
background-color: #73BD1B;
	color: #ffffff;
	display: inline-block;
	min-width: 100px;
	min-width: 120px;
	padding: 10px;
	text-align: center;
}

</style>

<!-- Modal style  -->

<!-- <style>
.modal-content {
	padding: 12px;
	width: 600px;
}

.modal-content .submit-popup img {
	width: 120px;
	height: auto;
}

.modal-content .submit-popup .close span:focus-visible {
	outline: none;
}

.modal-content .modal-footer {
	justify-content: center;
	border-top: none;
}

.modal-content .main-content .popup-main-heading {
	color: #000000;
	font-size: 18px;
	font-weight: 600;
	margin: 10px 0 10px 0;
}

.modal-content .main-content .sub-heading {
	color: #4D4D4D;
	font-size: 16px;
}

.modal-footer .btn {
	width: 140px;
	background-color: #73BD1B;
	color: #fff;
	font-size: 16px;
}

.modal-footer .btn:focus {
	outline: 0;
	box-shadow: none;
} -->
</style>

<div class="form-group wizard-navigation-box">
	<div class="wizard-navigation-box-right">
		<a id="save-continue" href="#" class="btn btn-secondary form-wizard-previous-btn"
			disabled> Previous </a> 
			<a href="#" class="btn btn-success form-wizard-next-btn"> Next </a> 
			<!-- Button trigger modal -->
		<a type="button" class="btn form-wizard-modal-btn hide" data-toggle="modal"
			data-target="#exampleModal">Finish</a>
			<!-- <a href="#" class="btn btn-secondary form-wizard-save-btn"> Save as Draft </a> -->
			 <!-- <a href="javascript:;" class="final-submit hide wizard-submit-btn" onclick="" id="save-continue">Finish</a> -->
	</div>
</div>

		

		<!-- Modal -->
		<!-- <div class="modal fade" id="exampleModal" tabindex="-1"
			aria-labelledby="exampleModalLabel" aria-hidden="true">
			<div class="modal-dialog">
				<div class="modal-content">
					<div class="row">
						<div class="col-md-12">
							<div class="submit-popup">
								<img src="./images/gaurs-logo.png" alt="GAURS Logo"
									class="img-fluid mb-3">
								<button type="button" class="close" data-dismiss="modal"
									aria-label="Close">
									<span aria-hidden="true">&times;</span>
								</button>
							</div>
							<div class="main-content text-center">

								<svg width="52" height="52" viewBox="0 0 52 52" fill="none"
									xmlns="http://www.w3.org/2000/svg">
                                <g clip-path="url(#clip0_1502_876)">
                                    <path fill-rule="evenodd"
										clip-rule="evenodd"
										d="M26 0C40.3599 0 52 11.6401 52 26C52 40.3599 40.3599 52 26 52C11.6401 52 0 40.3599 0 26C0 11.6401 11.6401 0 26 0Z"
										fill="#73BD1B" />
                                    <path
										d="M39.7379 14.5469H41.691C33.3761 23.7809 26.9299 31.3951 21.1571 42.5294C18.1518 36.1045 15.4736 31.6693 9.48145 27.557L11.7189 27.0513C16.1968 30.7146 18.555 34.7862 21.1571 40.3509C26.4698 30.1032 32.3533 22.8374 39.7379 14.5469Z"
										fill="#73BD1B" />
                                    <path
										d="M16.0505 23.8935C18.0482 25.0442 19.3472 26.0009 20.8961 27.7072C24.9108 21.2448 29.2689 17.6637 34.9361 12.5815L35.4896 12.3672H41.691C33.3761 21.6023 26.9299 29.2164 21.1571 40.3507C18.1518 33.9259 15.4736 29.4906 9.48145 25.3773L16.0505 23.8935Z"
										fill="white" />
                                </g>
                                <defs>
                                    <clipPath id="clip0_1502_876">
                                        <rect width="52" height="52"
										fill="white" />
                                    </clipPath>
                                </defs>
                            </svg>
								<p class="popup-main-heading">Success!</p>
								<span class="sub-heading">You project has been
									successfully created.</span>
							</div>
							<div class="modal-footer">
								<button type="button" class="btn" data-dismiss="modal">Done</button>
								<button type="button" class="btn">Done</button>
							</div>

						</div>
					</div>
				</div>
			</div>
		</div> -->
