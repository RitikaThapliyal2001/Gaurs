<%@ include file="/init.jsp" %>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script src='https://cdn.jsdelivr.net/npm/fullcalendar@6.1.17/index.global.min.js'></script>

<style>
	.custom-dropdown svg {
		margin-left: 10px;
	}

	select {
		width: 154px;
		margin: 5px 0px 6px 1px;
		border: none;
		display: inline-flex;
		align-items: center;
		white-space: nowrap;
	}

	.custom-dropdown {
		border-radius: 8px;
		border: 1px solid var(--white);
	    padding: 4px;
	    background-color:var(--white);
	}

	.date-selector:focus {
		outline: none !important;
	}

	.gaur-dashboard-header {
		display: flex;
		justify-content: space-between;
		align-items: baseline;
		margin-top: 10px;
	}

	.gaur-dashboard-header .dashboard-title {
		font-weight: 600;
		font-size: 16px;
	}

	.custom-card {
		border: 1px solid #eaeaea;
		padding: 15px;
		box-shadow: 0 2px 5px var(--black);
		background-color: var(--white);
	}

	.custom-card .custom-progress {
		background-color: var(--success);
		border-radius: 5px;
		text-align: center;
		margin-top: 30px;
	}

	.main-box {
		display: flex;
		justify-content: space-between;
	}

	.custom-card .custom-progress .percentage {
		font-size: 14px;
		font-weight: 600;
		color: var(--secondary);
	}

	.main-box .right .sub-text {
		color: #8E8E8E;
		font-size: 0.9rem;
	}

	.main-box .right {
		text-align: right;
	}


	/* graph bar css */
	.analytics-container {
		width: 100%;
		margin-top: 20px;
		padding: 10px 10px;
		background-color: var(--white);
	}

	.analytics-container .main-heading {
		font-size: 1rem;
		font-weight: 500;
		line-height: 1.2rem;
	}

	.analytics-container .income-percentage-box {
		display: inline-block;
		background-color: var(--success);
		color: var(--secondary);
		padding: 0px 8px;
		border-radius: 4px;
	}

	.analytics-container .percentage {
		font-size: 12px;
	}

	.analytics-container .expenses-percentage-box {
		display: inline-block;
		background-color: var(--info);
		color: var(--warning);
		padding: 0px 8px;
		border-radius: 4px;
	}

	.analytics-container .summary-box {
		margin-top: 20px;
		display: flex;
		justify-content: center;
		text-align: center;
	}

	.analytics-container .summary-box .bottom-box-heading {
		font-size: 12px;
		color: var(--black);
	}

	.analytics-container .summary-box .total-value {
		font-size: 14px;
		font-weight: 600;
	}

	#chart-container canvas {
		position: absolute;
		top: 0;
		left: 0;
	}

	#salesChart {
		width: 100% !important;
		height: 239px !important;
	}
	#chart-container {
		width: 240px;
		height: 230px;
		position: relative;
	}

	#projectCategoryChart {
		width: 400px;
		height: 380px;
	}

	.center-text {
		position: absolute;
		top: 50%;
		left: 50%;
		transform: translate(-50%, -50%);
		font-size: 14px;
		font-weight: bold;
		color: #666;
		text-align: center;
	}

	.legend-container {
		display: flex;
		justify-content: space-between;
		font-size: 14px;
	}

	.chart-heading h3 {
		margin-top: 0;
		margin-bottom: 20px;
		font-size: 1rem;
		font-weight: 600;
	}

	.legend-container ul {
		list-style: none;
		padding: 0;
	}

	.legend-container li {
		margin-bottom: 8px;
		display: flex;
		align-items: center;
	}

	.legend-container span {
		width: 6px;
		height: 6px;
		margin-right: 8px;
		display: inline-block;
	}

	.dash-section {
	 border: 1px solid #dedede;
	 display: inline-block;
	 border-radius: 4px;
	 width: 100%;
	 height:93%;
	 }

	 .calendar-wrapper{
		border: 1px solid #dedede;
		display: inline-block;
		padding: 0px 8px;
		border-radius: 4px;
		width: 100%;
		height:659px;
	 }
	 .chart{
		height: 227px;
	 }
	 .table-title {
		text-align: center;
		padding: 16px;
		margin: 0;
		font-size: 20px;
		font-weight: bold;
		border-bottom: 1px solid #e0e0e0;
	   }

	.status.overdue {
	color: orange;
	}

	.status.completed {
	color: red;
	}

	.status.in-progress {
	color: green;
	}

	.status.pending {
	color: blue;
	}
	.task-table th{
	  background-color: #f2f8fe;
	}
	/* .table th,
	.table td {
	border-bottom: none !important;
	} */

	.custom-card {
    box-shadow: rgba(0, 0, 0, 0.02) 0px 1px 3px 0px, rgba(27, 31, 35, 0.15) 0px 0px 0px 1px;
    }

	.fc .fc-toolbar{
		margin-top: 10px!important;
	}
	 .fc-daygrid-event .fc-event-time {
    display: none !important;
</style>


<section class="outer-main">
	<div class="container-fluid">
		<div class="row">
			<div class="col-md-12">
				<div class="gaur-dashboard-header">
					<p class="mb-0 dashboard-title">Dashboard</p>

					<div class="dropdown">
						<span class="dropdown-icon">
							<div class="custom-dropdown">
								<svg width="14" height="15" viewBox="0 0 14 15" fill="none"
									xmlns="http://www.w3.org/2000/svg">
									<path
										d="M13.375 5.375H0.625M10.5417 1.125V2.54167M3.45833 1.125V2.54167M11.25 7.5H9.83333M7.70833 7.5H6.29167M4.16667 7.5H2.75M11.25 9.625H9.83333M7.70833 9.625H6.29167M4.16667 9.625H2.75M11.25 11.75H9.83333M7.70833 11.75H6.29167M4.16667 11.75H2.75M11.1083 13.875H2.89167C2.09826 13.875 1.70152 13.875 1.3985 13.7206C1.13195 13.5848 0.915205 13.368 0.779417 13.1015C0.625001 12.7985 0.625 12.4017 0.625 11.6083V4.80833C0.625 4.01492 0.625001 3.61822 0.779417 3.31518C0.915205 3.04861 1.13195 2.83189 1.3985 2.69608C1.70152 2.54167 2.09826 2.54167 2.89167 2.54167H11.1083C11.9017 2.54167 12.2984 2.54167 12.6015 2.69608C12.8681 2.83189 13.0848 3.04861 13.2206 3.31518C13.375 3.61822 13.375 4.01492 13.375 4.80833V11.6083C13.375 12.4017 13.375 12.7985 13.2206 13.1015C13.0848 13.368 12.8681 13.5848 12.6015 13.7206C12.2984 13.875 11.9017 13.875 11.1083 13.875Z"
										stroke="black" stroke-linecap="round" />
								</svg>
								<select id="status" class="date-selector">
									<option value="" selected disabled>Please Select</option>
									<option value="this_month">This Month</option>
									<option value="last_month">Last Month</option>
									<option value="last_three_months">Last Three Months</option>
									<option value="last_Six_months">Last Six Months</option>
									<option value="last_One_Year">Last One Year</option>
								</select>

							</div>

						</span>
					</div>
				</div>
			</div>

			<div class="col-md-3 mt-4">
			  <a href="/group/guest/projects" style="text-decoration: none; color: inherit;">
				<div class="custom-card">
					<div class="main-box">
						<div class="left">
							<svg width="37" height="33" viewBox="0 0 37 33" fill="none"
								xmlns="http://www.w3.org/2000/svg">
								<rect width="37" height="33" rx="4" fill="#F2F1F8" />
								<path fill-rule="evenodd" clip-rule="evenodd"
									d="M14 11H22V17H14V11ZM16 12.8V15.2H20V12.8H16Z"
									fill="url(#paint0_linear_1598_10)" />
								<path fill-rule="evenodd" clip-rule="evenodd"
									d="M26 7H10.5714V9.37491H8V11.1562H10.5714V15.3255H8V17.1068H10.5714V21.2762H8V23.0575H10.5714V26H26V7ZM12.5 8.78125V24.2187H24.0714V8.78125H12.5Z"
									fill="url(#paint1_linear_1598_10)" />
								<defs>
									<linearGradient id="paint0_linear_1598_10" x1="18" y1="11" x2="18" y2="17"
										gradientUnits="userSpaceOnUse">
										<stop stop-color="#262262" />
										<stop offset="1" stop-color="#4E45C8" />
									</linearGradient>
									<linearGradient id="paint1_linear_1598_10" x1="17" y1="7" x2="17" y2="26"
										gradientUnits="userSpaceOnUse">
										<stop stop-color="#262262" />
										<stop offset="1" stop-color="#4E45C8" />
									</linearGradient>
								</defs>
							</svg>
						</div>
						<div class="right">
							<div>
								<p class="count-number mb-0"><strong>20</strong></p>
								<span class="sub-text">Total Projects</span>
							</div>
						</div>
					</div>
					<div class="custom-progress">
						<small class="text-success">
							<svg width="8" height="9" viewBox="0 0 8 9" fill="none"
								xmlns="http://www.w3.org/2000/svg">
								<path d="M4 1V8M4 1L1 4M4 1L7 4" stroke="#7BC999" stroke-width="2"
									stroke-linecap="round" stroke-linejoin="round" />
							</svg>

							<span class="percentage ml-2">4.42%</span></small>
					</div>
				</div>
			  </a>
			</div>

			<div class="col-md-3 mt-4">
			  <a href="/group/guest/task" style="text-decoration: none; color: inherit;">
				<div class="custom-card">
					<div class="main-box">
						<div class="left">
							<svg width="37" height="33" viewBox="0 0 37 33" fill="none"
								xmlns="http://www.w3.org/2000/svg">
								<rect width="37" height="33" rx="4" fill="#F2F1F8" />
								<path fill-rule="evenodd" clip-rule="evenodd"
									d="M14 11H22V17H14V11ZM16 12.8V15.2H20V12.8H16Z"
									fill="url(#paint0_linear_1598_10)" />
								<path fill-rule="evenodd" clip-rule="evenodd"
									d="M26 7H10.5714V9.37491H8V11.1562H10.5714V15.3255H8V17.1068H10.5714V21.2762H8V23.0575H10.5714V26H26V7ZM12.5 8.78125V24.2187H24.0714V8.78125H12.5Z"
									fill="url(#paint1_linear_1598_10)" />
								<defs>
									<linearGradient id="paint0_linear_1598_10" x1="18" y1="11" x2="18" y2="17"
										gradientUnits="userSpaceOnUse">
										<stop stop-color="#262262" />
										<stop offset="1" stop-color="#4E45C8" />
									</linearGradient>
									<linearGradient id="paint1_linear_1598_10" x1="17" y1="7" x2="17" y2="26"
										gradientUnits="userSpaceOnUse">
										<stop stop-color="#262262" />
										<stop offset="1" stop-color="#4E45C8" />
									</linearGradient>
								</defs>
							</svg>


						</div>
						<div class="right">
							<div>
								<p class="count-number mb-0"><strong>190</strong></p>
								<span class="sub-text">Total Task</span>
							</div>
						</div>
					</div>
					<div class="custom-progress">
						<small class="text-success">
							<svg width="8" height="9" viewBox="0 0 8 9" fill="none"
								xmlns="http://www.w3.org/2000/svg">
								<path d="M4 1V8M4 1L1 4M4 1L7 4" stroke="#7BC999" stroke-width="2"
									stroke-linecap="round" stroke-linejoin="round" />
							</svg>

							<span class="percentage ml-2">4.42%</span></small>
					</div>
				</div>
			   </a>
			</div>


			<div class="col-md-3 mt-4">
			  <a href="/group/guest/task" style="text-decoration: none; color: inherit;">
				<div class="custom-card">
					<div class="main-box">
						<div class="left">
							<svg width="37" height="33" viewBox="0 0 37 33" fill="none"
								xmlns="http://www.w3.org/2000/svg">
								<rect width="37" height="33" rx="4" fill="#F2F1F9" />
								<path fill-rule="evenodd" clip-rule="evenodd"
									d="M13.3333 15.3173L15.8524 15.2848C16.825 15.8461 17.6956 16.5714 18.4456 17.4899C20.3848 14.275 22.6115 11.6416 25.0594 9.44571H26.9785C23.5548 13.2498 20.7605 17.3214 18.526 21.6342C17.3322 19.0719 15.6606 16.9162 13.3333 15.3173ZM27.4192 13.3194L25.9053 13.8993C25.9749 14.0941 26.0398 14.2998 26.0971 14.5302C26.2965 15.308 26.3739 16.1028 26.3352 16.8884C26.2965 17.6817 26.1404 18.4611 25.8697 19.2033C25.6038 19.9347 25.228 20.626 24.7502 21.2492C24.2878 21.8523 23.728 22.395 23.077 22.8497H23.0755C22.8342 23.0182 22.5899 23.1729 22.3425 23.312C22.0904 23.4527 21.8353 23.5811 21.5755 23.6955C20.9956 23.9507 20.4064 24.1347 19.8157 24.246C19.2126 24.3605 18.608 24.4022 18.0095 24.3728L17.8147 24.362L17.3894 25.9517L17.6802 25.9733C18.4425 26.0321 19.2157 25.9934 19.9873 25.8589C20.742 25.7259 21.4951 25.5001 22.2311 25.1739C22.5342 25.0393 22.8342 24.8893 23.1327 24.7208C23.4234 24.5569 23.7126 24.3744 24.0017 24.1718C24.795 23.6182 25.4754 22.9595 26.0383 22.2265C26.6213 21.4688 27.0744 20.6322 27.3945 19.7507C27.7192 18.8569 27.9094 17.9167 27.9543 16.9611C28.0006 16.0178 27.9063 15.0621 27.6651 14.1235C27.5986 13.8513 27.5135 13.5884 27.4192 13.3194ZM12.7503 24.0667C13.3055 24.4996 13.9008 24.863 14.5225 25.1522L14.7838 25.2744L15.2091 23.6893L15.0312 23.5997C14.5797 23.3754 14.1452 23.1017 13.7369 22.7832C13.3349 22.4708 12.9591 22.112 12.6158 21.7115L12.4844 21.56L11.0663 22.378L11.2488 22.5991C11.7003 23.1512 12.2045 23.6399 12.7503 24.0667ZM9.08852 17.7513C9.1844 18.4425 9.35914 19.1245 9.61274 19.7848L9.7148 20.0507L11.1328 19.2327L11.0648 19.0425C10.89 18.5523 10.7663 18.0482 10.6937 17.5394C10.621 17.0307 10.6024 16.5142 10.6349 15.9992L10.6473 15.7998L9.06378 15.373L9.03749 15.6606C8.97409 16.3564 8.9911 17.057 9.08852 17.7513ZM10.2962 11.7885C10.1555 12.0282 10.0256 12.2694 9.90965 12.5153L9.78284 12.7781L11.3679 13.2034L11.4576 13.0287C11.5473 12.8539 11.6416 12.6838 11.7421 12.5199C11.8426 12.3529 11.9509 12.189 12.0653 12.0297C12.2524 11.7653 12.455 11.5101 12.6684 11.2673C12.8802 11.0261 13.1029 10.7988 13.3333 10.59L13.4771 10.457L12.656 9.03283L12.4333 9.22613C12.1256 9.4952 11.8287 9.78591 11.5457 10.0998C11.2627 10.4137 10.9967 10.7447 10.7493 11.0911C10.5854 11.3215 10.4339 11.5534 10.2962 11.7885ZM16.8003 7.11997C16.2575 7.2112 15.7317 7.35347 15.2276 7.54367L14.9585 7.64419L15.7781 9.06376L15.9668 8.99726C16.3518 8.86428 16.7508 8.76376 17.1606 8.70036C17.5626 8.63696 17.974 8.61067 18.3946 8.61995C18.5817 8.62459 18.7796 8.63696 18.9807 8.66015C19.1755 8.6818 19.3688 8.71118 19.559 8.74984C19.7569 8.79005 19.9533 8.83644 20.1466 8.89366C20.3384 8.95087 20.5332 9.01737 20.7327 9.09469H20.7342C20.943 9.1751 21.1641 9.16427 21.3543 9.08077C21.5445 8.99726 21.7023 8.84108 21.7827 8.63232C21.8631 8.42356 21.8523 8.20243 21.7688 8.01223C21.6853 7.82202 21.5291 7.66429 21.3203 7.58388C21.0837 7.49264 20.844 7.41069 20.5997 7.33801C20.3554 7.26687 20.1172 7.20657 19.8806 7.16017C19.641 7.11224 19.4028 7.07512 19.1678 7.04884C18.9281 7.02255 18.6838 7.00554 18.4332 6.99935C17.8766 6.99007 17.3307 7.03028 16.8003 7.11997Z"
									fill="url(#paint0_linear_1514_1991)" />
								<defs>
									<linearGradient id="paint0_linear_1514_1991" x1="18.4828" y1="6.99805"
										x2="18.4828" y2="26" gradientUnits="userSpaceOnUse">
										<stop stop-color="#262262" />
										<stop offset="1" stop-color="#4E45C8" />
									</linearGradient>
								</defs>
							</svg>
						</div>
						<div class="right">
							<div>
								<p class="count-number mb-0"><strong>50</strong></p>
								<span class="sub-text">In Progress Task</span>
							</div>
						</div>
					</div>
					<div class="custom-progress">
						<small class="text-success">
							<svg width="8" height="9" viewBox="0 0 8 9" fill="none"
								xmlns="http://www.w3.org/2000/svg">
								<path d="M4 1V8M4 1L1 4M4 1L7 4" stroke="#7BC999" stroke-width="2"
									stroke-linecap="round" stroke-linejoin="round" />
							</svg>

							<span class="percentage ml-2">4.42%</span></small>
					</div>
				</div>
			   </a>
			</div>



			<div class="col-md-3 mt-4">
			  <a href="/group/guest/task" style="text-decoration: none; color: inherit;">
				<div class="custom-card">
					<div class="main-box">
						<div class="left">
							<svg width="37" height="33" viewBox="0 0 37 33" fill="none"
								xmlns="http://www.w3.org/2000/svg">
								<rect width="37" height="33" rx="4" fill="#F2F1F9" />
								<path
									d="M26.4813 9.9544C26.4858 9.89859 26.4879 9.84263 26.4879 9.78681C26.4879 8.25016 25.2973 7 23.8338 7C23.8037 7 23.7745 7.00123 23.7064 7.00437L11.758 7.00349C11.7235 7.00174 11.6885 7 11.6521 7C10.1909 7 9.0023 8.2477 9.0023 9.78316L9.00598 10.0078H9L9.00764 22.2093L9.00447 22.6273C9.00447 24.1455 10.1806 25.3805 11.6263 25.3805C11.6589 25.3805 11.7632 25.3756 11.765 25.3756L23.6583 25.3773C23.7166 25.3847 23.7797 25.3869 23.8448 25.3869C24.5443 25.3869 25.2025 25.1008 25.6979 24.5809C26.1935 24.0613 26.4663 23.3712 26.4663 22.6369L26.4635 22.3905H26.4814L26.4813 9.95438V9.9544ZM11.6833 24.1831L11.6328 24.179C10.8023 24.179 10.1456 23.464 10.138 22.5525V12.5079H25.344L25.353 22.458L25.3357 22.5167C25.3253 22.5544 25.3201 22.5902 25.3201 22.6228C25.3201 23.4509 24.7038 24.1355 23.9167 24.1814L23.7055 24.1941V24.1833L11.6833 24.1831ZM25.3438 11.3134H10.1391L10.1318 9.96121L10.1484 9.90124C10.1586 9.86392 10.1637 9.8268 10.1637 9.79364C10.1637 8.92747 10.8419 8.2214 11.6906 8.21845L11.6994 8.21706L23.7732 8.21743L23.8252 8.22159C24.6519 8.22159 25.3245 8.92786 25.3245 9.79593C25.3245 9.82313 25.3283 9.85104 25.3373 9.88887L25.3438 9.907V11.3134H25.3438Z"
									fill="url(#paint0_linear_0_1)" />
								<path
									d="M21.3768 15.3538C21.2229 15.3538 21.0777 15.4169 20.9683 15.5318L16.6044 20.1141L14.52 17.9255C14.4117 17.8106 14.267 17.7473 14.1129 17.7473C13.9588 17.7473 13.8136 17.8105 13.7043 17.925C13.5954 18.0382 13.5349 18.1896 13.5344 18.3514C13.5341 18.5136 13.5944 18.6663 13.7042 18.7819L16.1954 21.3979C16.3042 21.5119 16.4495 21.5747 16.6044 21.5747C16.7592 21.5747 16.9045 21.5119 17.0133 21.3977L21.7837 16.3887C21.8927 16.2757 21.9531 16.1245 21.9536 15.9625C21.954 15.7996 21.8935 15.6465 21.7841 15.5321C21.6756 15.417 21.531 15.3538 21.3768 15.3538H21.3768Z"
									fill="url(#paint1_linear_0_1)" />
								<defs>
									<linearGradient id="paint0_linear_0_1" x1="17.744" y1="7" x2="17.744"
										y2="25.3869" gradientUnits="userSpaceOnUse">
										<stop stop-color="#262262" />
										<stop offset="1" stop-color="#4E45C8" />
									</linearGradient>
									<linearGradient id="paint1_linear_0_1" x1="17.744" y1="15.3538" x2="17.744"
										y2="21.5747" gradientUnits="userSpaceOnUse">
										<stop stop-color="#262262" />
										<stop offset="1" stop-color="#4E45C8" />
									</linearGradient>
								</defs>
							</svg>
						</div>
						<div class="right">
							<div>
								<p class="count-number mb-0"><strong>30</strong></p>
								<span class="sub-text">Completed Task</span>
							</div>
						</div>
					</div>
					<div class="custom-progress">
						<small class="text-success">
							<svg width="8" height="9" viewBox="0 0 8 9" fill="none"
								xmlns="http://www.w3.org/2000/svg">
								<path d="M4 1V8M4 1L1 4M4 1L7 4" stroke="#7BC999" stroke-width="2"
									stroke-linecap="round" stroke-linejoin="round" />
							</svg>

							<span class="percentage ml-2">4.42%</span></small>
					</div>
				</div>
			  </a>
			</div>

			<div class=col-md-6>
				<div class="row">
			 <div class="col-md-12">
				<div class="analytics-container shadow-sm custom-card">
					<h3 class="main-heading text-center">Sales Analytics</h3>
					<canvas id="salesChart"></canvas>
					<!--<div class="summary-box">
						 <div class="row">
							<div class="col-md-6">
								<p class="bottom-box-heading mb-0">Income</p>
								<span class="total-value">₹100000</span>
								<div class="income-percentage-box">
									<svg width="8" height="9" viewBox="0 0 8 9" fill="none"
										xmlns="http://www.w3.org/2000/svg">
										<path d="M4 1V8M4 1L1 4M4 1L7 4" stroke="#7BC999" stroke-width="2"
											stroke-linecap="round" stroke-linejoin="round"></path>
									</svg>
									<span class="percentage">4.42%</span>
								</div>
							</div>
							<div class="col-md-6">
								<p class="bottom-box-heading mb-0">Expenses</p>
								<span class="total-value">₹500000</span>
								<div class="expenses-percentage-box">
									<svg width="8" height="9" viewBox="0 0 8 9" fill="none"
										xmlns="http://www.w3.org/2000/svg">
										<path d="M4 8V1V8ZM4 8L1 5L4 8ZM4 8L7 5L4 8Z" fill="#EB7383" />
										<path d="M4 8V1M4 8L1 5M4 8L7 5" stroke="#EB7383" stroke-width="2"
											stroke-linecap="round" stroke-linejoin="round" />
									</svg>
									<span class="percentage">6.42%</span>
								</div>
							</div>
						</div> 
					</div>-->
				</div>
			</div>

			<div class="col-md-12 mt-4">
				<div class="card shadow-sm">
					<div class="card-body">
						<div class="container" id="dataChart">
							<div class="row">
								<div class="col-md-6">
									<div id="chart-container">
										<canvas id="projectCategoryChart" width="431" height="413"
											style="display: block; box-sizing: border-box; height: 230px; width: 240px;"></canvas>
										<div class="center-text">Task<br>Percentage</div>
									</div>
								</div>
								<div class="col-md-6 mt-5">
									<div class="chart-heading">
										<h3>Task Summary</h3>
									</div>
									<div class="legend-container">
										<ul>
											<li><span style="background-color: #F6F6F6;"></span>Total Task
											</li>
											<li><span style="background-color: #FFAE4C;"></span>Overdue Task</li>
											<li><span style="background-color: #262262;"></span>Completed Task
											</li>
										</ul>
										<ul>
											<!-- <li><span style="background-color: #BD1BBA;"></span>Retail</li> -->
											<li><span style="background-color: #4C76FF;"></span>In progress Task
											</li>
											<li><span style="background-color: #73BD1B;"></span>Pending Task</li>
										</ul>
									</div>
								</div>
							</div>

						</div>
					</div>
				</div>
			</div>

			<div class="col-md-12">
				<div class="card shadow-sm dash-section">
				 <div>
					<div>
						<h2 class="table-title">Task Table</h2>
					</div>
					<div class="task-table">
						<table class="table">
							<thead>
								<tr>
									<th>Task Name</th>
									<th>Start Date</th>
									<th>Due Date</th>
									<th>Status </th>
								</tr>
							</thead>
							<tbody>
								<tr>
									<td>Loream Ipsum Loream Ipsum</td>
									<td>03/12/2024</td>
									<td>03/02/2025</td>
									<td class="status overdue">Overdue</td>
								</tr>
								<tr>
									<td>Lorem Ipsum Lorem Ipsum</td>
									<td>03/12/2024</td>
									<td>03/02/2025</td>
									<td class="status completed">Completed</td>

								</tr>
								<tr>
									<td>Lorem Ipsum Lorem Ipsum</td>
									<td>03/12/2024</td>
									<td>04/02/2025</td>
									<td class="status in-progress">In Progress</td>
								</tr>
								<tr>
									<td>Lorem Ipsum Lorem Ipsum</td>
									<td>04/09/2024</td>
									<td>12/11/2024</td>
									<td class="status pending">Pending</td>
								</tr>
							  
							</tbody>
						</table>
					</div>
				</div>
			</div>
		</div>
   </div>
</div>

			<div class="col-md-6">
				<div class="row">
			 <div class="col-md-6 mt-4">
			  <a href="/group/guest/task" style="text-decoration: none; color: inherit;">
				<div class="custom-card">
					<div class="main-box">
						<div class="left">
							<svg width="37" height="33" viewBox="0 0 37 33" fill="none"
								xmlns="http://www.w3.org/2000/svg">
								<rect width="37" height="33" rx="4" fill="#F2F1F9" />
								<path
									d="M21.75 15C24.7876 15 27.25 17.4624 27.25 20.5C27.25 23.5376 24.7876 26 21.75 26C18.7124 26 16.25 23.5376 16.25 20.5C16.25 17.4624 18.7124 15 21.75 15ZM21.75 22.875C21.4048 22.875 21.125 23.1548 21.125 23.5C21.125 23.8452 21.4048 24.125 21.75 24.125C22.0952 24.125 22.375 23.8452 22.375 23.5C22.375 23.1548 22.0952 22.875 21.75 22.875ZM22 6C23.7949 6 25.25 7.45507 25.25 9.25V15.0218C24.7868 14.7253 24.2835 14.4858 23.75 14.3135V11.5H8.75V20.75C8.75 21.7165 9.5335 22.5 10.5 22.5H15.5635C15.7358 23.0335 15.9753 23.5368 16.2718 24H10.5C8.70507 24 7.25 22.5449 7.25 20.75V9.25C7.25 7.45507 8.70507 6 10.5 6H22ZM21.75 17C21.4739 17 21.25 17.2239 21.25 17.5V21.5C21.25 21.7761 21.4739 22 21.75 22C22.0261 22 22.25 21.7761 22.25 21.5V17.5C22.25 17.2239 22.0261 17 21.75 17ZM22 7.5H10.5C9.5335 7.5 8.75 8.2835 8.75 9.25V10H23.75V9.25C23.75 8.2835 22.9665 7.5 22 7.5Z"
									fill="url(#paint0_linear_1598_97)" />
								<defs>
									<linearGradient id="paint0_linear_1598_97" x1="17.25" y1="6" x2="17.25" y2="26"
										gradientUnits="userSpaceOnUse">
										<stop stop-color="#262262" />
										<stop offset="1" stop-color="#4E45C8" />
									</linearGradient>
								</defs>
							</svg>
						</div>
						<div class="right">
							<div>
								<p class="count-number mb-0"><strong>10</strong></p>
								<span class="sub-text">Overdue Task</span>
							</div>
						</div>
					</div>
					<div class="custom-progress">
						<small class="text-success">
							<svg width="8" height="9" viewBox="0 0 8 9" fill="none"
								xmlns="http://www.w3.org/2000/svg">
								<path d="M4 1V8M4 1L1 4M4 1L7 4" stroke="#7BC999" stroke-width="2"
									stroke-linecap="round" stroke-linejoin="round" />
							</svg>

							<span class="percentage ml-2">Due This Week</span></small>
					</div>
				</div>
			  </a>
			</div>

			<div class="col-md-6 mt-4">
			  <a href="/group/guest/task" style="text-decoration: none; color: inherit;">
				<div class="custom-card">
					<div class="main-box">
						<div class="left">
							<svg width="37" height="33" viewBox="0 0 37 33" fill="none"
								xmlns="http://www.w3.org/2000/svg">
								<rect width="37" height="33" rx="4" fill="#F2F1F9" />
								<path
									d="M26.4813 9.9544C26.4858 9.89859 26.4879 9.84263 26.4879 9.78681C26.4879 8.25016 25.2973 7 23.8338 7C23.8037 7 23.7745 7.00123 23.7064 7.00437L11.758 7.00349C11.7235 7.00174 11.6885 7 11.6521 7C10.1909 7 9.0023 8.2477 9.0023 9.78316L9.00598 10.0078H9L9.00764 22.2093L9.00447 22.6273C9.00447 24.1455 10.1806 25.3805 11.6263 25.3805C11.6589 25.3805 11.7632 25.3756 11.765 25.3756L23.6583 25.3773C23.7166 25.3847 23.7797 25.3869 23.8448 25.3869C24.5443 25.3869 25.2025 25.1008 25.6979 24.5809C26.1935 24.0613 26.4663 23.3712 26.4663 22.6369L26.4635 22.3905H26.4814L26.4813 9.95438V9.9544ZM11.6833 24.1831L11.6328 24.179C10.8023 24.179 10.1456 23.464 10.138 22.5525V12.5079H25.344L25.353 22.458L25.3357 22.5167C25.3253 22.5544 25.3201 22.5902 25.3201 22.6228C25.3201 23.4509 24.7038 24.1355 23.9167 24.1814L23.7055 24.1941V24.1833L11.6833 24.1831ZM25.3438 11.3134H10.1391L10.1318 9.96121L10.1484 9.90124C10.1586 9.86392 10.1637 9.8268 10.1637 9.79364C10.1637 8.92747 10.8419 8.2214 11.6906 8.21845L11.6994 8.21706L23.7732 8.21743L23.8252 8.22159C24.6519 8.22159 25.3245 8.92786 25.3245 9.79593C25.3245 9.82313 25.3283 9.85104 25.3373 9.88887L25.3438 9.907V11.3134H25.3438Z"
									fill="url(#paint0_linear_0_1)" />
								<path
									d="M21.3768 15.3538C21.2229 15.3538 21.0777 15.4169 20.9683 15.5318L16.6044 20.1141L14.52 17.9255C14.4117 17.8106 14.267 17.7473 14.1129 17.7473C13.9588 17.7473 13.8136 17.8105 13.7043 17.925C13.5954 18.0382 13.5349 18.1896 13.5344 18.3514C13.5341 18.5136 13.5944 18.6663 13.7042 18.7819L16.1954 21.3979C16.3042 21.5119 16.4495 21.5747 16.6044 21.5747C16.7592 21.5747 16.9045 21.5119 17.0133 21.3977L21.7837 16.3887C21.8927 16.2757 21.9531 16.1245 21.9536 15.9625C21.954 15.7996 21.8935 15.6465 21.7841 15.5321C21.6756 15.417 21.531 15.3538 21.3768 15.3538H21.3768Z"
									fill="url(#paint1_linear_0_1)" />
								<defs>
									<linearGradient id="paint0_linear_0_1" x1="17.744" y1="7" x2="17.744"
										y2="25.3869" gradientUnits="userSpaceOnUse">
										<stop stop-color="#262262" />
										<stop offset="1" stop-color="#4E45C8" />
									</linearGradient>
									<linearGradient id="paint1_linear_0_1" x1="17.744" y1="15.3538" x2="17.744"
										y2="21.5747" gradientUnits="userSpaceOnUse">
										<stop stop-color="#262262" />
										<stop offset="1" stop-color="#4E45C8" />
									</linearGradient>
								</defs>
							</svg>
						</div>
						<div class="right">
							<div>
								<p class="count-number mb-0"><strong>30</strong></p>
								<span class="sub-text">Completed Task</span>
							</div>
						</div>
					</div>
					<div class="custom-progress">
						<small class="text-success">
							<svg width="8" height="9" viewBox="0 0 8 9" fill="none"
								xmlns="http://www.w3.org/2000/svg">
								<path d="M4 1V8M4 1L1 4M4 1L7 4" stroke="#7BC999" stroke-width="2"
									stroke-linecap="round" stroke-linejoin="round" />
							</svg>

							<span class="percentage ml-2">4.42%</span></small>
					</div>
				</div>
			   </a>	
			</div>

			<div class="col-md-12">
				<div class="card shadow-sm calendar-wrapper mt-4 ">
				<div id='calendar'></div>
				</div>
			</div>
		</div>
	</div>
 </div>
</div>
</section>


<script>
   // Pie Chart Data
   var ctx = document.getElementById('projectCategoryChart').getContext('2d');
        var data = {
            labels: [
                'Residential',
                'Premium',
                'Commercial',
                'Retail',
                'Town Ship',
                'Luxury'
            ],
            datasets: [{
                data: [20, 15, 20, 20, 15, 15],
                backgroundColor: [
                    '#F6F6F6', // Residential - Light Grey
                    '#FFAE4C', // Premium - Orange
                    '#262262', // Commercial - Navy Blue
                    '#BD1BBA', // Retail - Red
                    '#4C76FF', // Town Ship - Purple
                    '#73BD1B'  // Luxury - Green
                ],
                borderWidth: 1,
                hoverOffset: 18
            }]
        };

        // Chart Configuration
        var config = {
            type: 'doughnut',
            data: data,
            options: {
                cutout: '60%', // Cutout to create inner circle
                plugins: {
                    legend: {
                        display: false
                    },
                    tooltip: {
                        enabled: true
                    }
                },
                responsive: true,
                maintainAspectRatio: false
            }
        };

        var projectCategoryChart = new Chart(ctx, config);


    // sales chart bar
    var ctx = document.getElementById('salesChart').getContext('2d');

    var salesChart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['Mar 31', 'Apr 01', 'Apr 02', 'Apr 03', 'Apr 04', 'Apr 05', 'Apr 06', 'Apr 07', 'Apr 08', 'Apr 09', 'Apr 10'],
            datasets: [{
                label: 'Sales',
                data: [88, 90, 89, 85, 82, 84, 86, 89, 91, 94, 99],
                backgroundColor: '#66b3ff',
                borderWidth: 1,
                borderRadius: 5,
            }]
        },
        options: {
            responsive: true,
            plugins: {
                legend: {
                    display: false
                }
            },
            scales: {
                x: {
                    grid: {
                        display: false
                    }
                },
                y: {
                    beginAtZero: false,
                    min: 82,
                    max: 102,
                    grid: {
                        color: '#f1f1f1'
                    }
                }
            }
        }
    });


    document.addEventListener('DOMContentLoaded', function () {
        const currentUserName = Liferay.ThemeDisplay.getUserName(); // Get current user name

        var calendarEl = document.getElementById('calendar');
        var calendar = new FullCalendar.Calendar(calendarEl, {
          initialView: 'dayGridMonth',

          events: function (info, successCallback, failureCallback) {
            const start = info.startStr;
            const end = info.endStr;


            fetch("https://gaurs.giksindia.com/o/c/projecttodoses/", {
              method: "GET",
              headers: {
                Authorization: "Basic " + btoa("admin@gaurs.giksindia.com:Giks@123"),
                "Content-Type": "application/json",
                Accept: "application/json"
              }
            })
              .then(response => response.json())
              .then(data => {

                const filteredEvents = data.items
                  .filter(event =>
                    event.assignTo?.toLowerCase().trim() === currentUserName.toLowerCase().trim()
                  )
                  .map(event => ({
                    id: event.id,
                    title: event.createToDos.replace(/\n/g, ' '), // Replace newlines with a space
                    start: event.dateCreated,
                    end: event.dueDate
                  }));


                if (filteredEvents.length === 0) {
                  console.log("No events found for this user.");
                }

                successCallback(filteredEvents);
              })
              .catch(error => {
                failureCallback(error);
              });
          },

          eventDidMount: function (info) {
            // Show full title on hover as a tooltip
            info.el.setAttribute('title', info.event.title);
          }
        });

        calendar.render();
      });
</script>