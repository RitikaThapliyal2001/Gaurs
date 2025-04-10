<style>
.modal-content .main-content .popup-main-heading {
	color: var(--black);
	font-size: var(--font-size-lg);
	font-weight: var(--font-weight-normal);
	margin: 10px 0 10px 0;
}

.modal-content .main-content .sub-heading {
	color: var(--gray-800);
	font-size: var(--font-size-base);
}

</style>
<div class="modal fade" id="finishUserModal" tabindex="-1" aria-labelledby="finishUserModalLabel" aria-hidden="true" style="display: none;">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<img src="<%=themeDisplay.getCompanyLogo() %>" alt="Logo" height="48" width="120">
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
				<span class="sub-heading">Your project has been successfully
					created.</span>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn update-btn hidePopup"  onclick="window.location.href ='https://gaurs.giksindia.com/group/admin-portal/project-creation';" data-dismiss="modal">Done</button>
			</div>
		</div>
	</div>
</div>
<script>
$(".hidePopup").click(function () {
	$("#finishUserModal").modal("hide");
});
</script>
