<style>
.project-details .project-toggle-btns {
	display: flex;
	justify-content: space-between;
	margin-bottom: 25px;
	align-items:baseline;
}
.project-toggle-btns .toggle-btn {
	padding: 0.4rem 1.7rem;
	border: 1px solid var(--gray-500);
	background-color: var(--white);
	color: var(--black);
	border-radius: 5px;
	margin: 0 0.55rem;
	font-weight: 500;
	font-size: var(--font-size-base);
	cursor: pointer;
	transition: all 0.3s ease;
}

.project-toggle-btns .toggle-btn.active {
	background-color: var(--primary);
	color: var(--white);
	border: 1px solid var(--primary);
}

/* calender css */
.project-toggle-btns .custom-dropdown {
	border-radius: 5px;
	border: 1px solid var(--gray-500);
	padding: 2px;
	background-color: var(--white);
}

.project-toggle-btns .dropdown-icon svg {
	margin-left: 10px;
	width: var(--font-size-sm);
	height: 16px;
}

.project-toggle-btns .date-selector {
	border: none;
	padding: 6px 4px;
	width: 160px;
}
</style>
<section class="project-details hide">
	<div class="form-content">
		<div class="project-toggle-btns">
			<div class="project-tabs">
				<button id="active-btn" class="toggle-btn active">Active
					Projects</button>
				<button id="archived-btn" class="toggle-btn">Archived
					Projects</button>
			</div>
			<div class="dropdown">
				<span class="dropdown-icon">
					<div class="custom-dropdown">
						<svg width="14" height="15" viewBox="0 0 14 15" fill="none"
							xmlns="http://www.w3.org/2000/svg">
					<path
								d="M13.375 5.375H0.625M10.5417 1.125V2.54167M3.45833 1.125V2.54167M11.25 7.5H9.83333M7.70833 7.5H6.29167M4.16667 7.5H2.75M11.25 9.625H9.83333M7.70833 9.625H6.29167M4.16667 9.625H2.75M11.25 11.75H9.83333M7.70833 11.75H6.29167M4.16667 11.75H2.75M11.1083 13.875H2.89167C2.09826 13.875 1.70152 13.875 1.3985 13.7206C1.13195 13.5848 0.915205 13.368 0.779417 13.1015C0.625001 12.7985 0.625 12.4017 0.625 11.6083V4.80833C0.625 4.01492 0.625001 3.61822 0.779417 3.31518C0.915205 3.04861 1.13195 2.83189 1.3985 2.69608C1.70152 2.54167 2.09826 2.54167 2.89167 2.54167H11.1083C11.9017 2.54167 12.2984 2.54167 12.6015 2.69608C12.8681 2.83189 13.0848 3.04861 13.2206 3.31518C13.375 3.61822 13.375 4.01492 13.375 4.80833V11.6083C13.375 12.4017 13.375 12.7985 13.2206 13.1015C13.0848 13.368 12.8681 13.5848 12.6015 13.7206C12.2984 13.875 11.9017 13.875 11.1083 13.875Z"
								stroke="black" stroke-linecap="round"></path>
                 </svg>
						<select id="status" class="date-selector">
							<option value="" selected="" disabled="">Please Select</option>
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
		<div id="active-projects">
			<div class="data-table-box">
				<table id="project-list-table" class="dt-table display"
					style="width: 100%">
					<thead>
						<tr>
							<th>Project Id</th>
							<th>Project Name</th>
							<th>Category</th>
							<th>Start Date</th>
							<th>End Date</th>
							<th>Status</th>
							<th>Action</th>
						</tr>
					</thead>
					<tbody id="project-list">
					</tbody>
					</tbody>
				</table>
			</div>
		</div>

		<!-- Archived Projects Table -->
		<div id="archived-projects" class="hide">
			<div class="data-table-box">
				<table id="project-list-table" class="dt-table display"
					style="width: 100%">
					<thead>
						<tr>
							<th>Project Id</th>
							<th>Project Name</th>
							<th>Category</th>
							<th>Start Date</th>
							<th>End Date</th>
							<th>Status</th>
							<th>Action</th>
						</tr>
					</thead>
					<tbody id="project-list">
					</tbody>
				</table>
			</div>
		</div>
	</div>
</section>
<script>
$(document).ready(function () {
    // Check URL on page load
    if (window.location.search.includes("archived")) {
        $("#active-projects").addClass("hide");
        $("#archived-projects").removeClass("hide");
        $(".toggle-btn").removeClass("active");
        $("#archived-btn").addClass("active");
    } else {
        $("#archived-projects").addClass("hide");
        $("#active-projects").removeClass("hide");
        $(".toggle-btn").removeClass("active");
        $("#active-btn").addClass("active");
    }

    // Button click handler
    $(".toggle-btn").click(function () {
        $(".toggle-btn").removeClass("active");
        $(this).addClass("active");

        if ($(this).attr("id") === "archived-btn") {
            $("#active-projects").addClass("hide");
            $("#archived-projects").removeClass("hide");
        } else {
            $("#archived-projects").addClass("hide");
            $("#active-projects").removeClass("hide");
        }
    });
});

</script>