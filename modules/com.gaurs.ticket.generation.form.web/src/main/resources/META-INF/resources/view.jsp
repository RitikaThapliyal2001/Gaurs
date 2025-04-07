<%@ include file="/init.jsp" %>
<%@ include file="/js/common-js.jsp" %>
<%@ include file="/ticket-generation-popup.jsp" %>

<% if(friendlyURL.equals("ticket-generation")) { %>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

<style>
    :root {
        --primary-color: #2E7D32;
        --secondary-color: #4CAF50;
        --accent-color: #8BC34A;
        --dark-color: #1B5E20;
        --light-color: #F1F8E9;
        --text-color: #333;
        --text-light: #666;
        --border-color: #E0E0E0;
        --shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
        --transition: all 0.5s cubic-bezier(0.25, 0.8, 0.25, 1);
    }

    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Poppins', sans-serif;
    }

    .outer-main {
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 20px;
    }

    .gaurs-wrapper {
        display: flex;
        color: var(--text-color);
        max-width: 1366px;
        width: 100%;
        border-radius: 16px;
        box-shadow: var(--shadow);
        height: 760px;
        margin: auto;
    }

    .gaurs-image-container {
        flex: 1;
        display: flex;
        justify-content: center;
        padding: 20px;
        position: relative;
        overflow: hidden;
    }

    .gaurs-image {
        width: 100%;
        height: 100%;
        object-fit: fill;
        object-position: center;
        border-radius: 20px;
    }

    .gaurs-content {
        flex: 1;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 10px;
    }

    .gaurs-form-container {
        width: 100%;
        max-width: 495px;
        position: relative;
    }

    .gaurs-form {
        width: 100%;
        display: block;
        border-radius: 16px;
        padding: 30px;
        position: relative;
        transform: translateY(0);
        opacity: 1;
        transition: var(--transition);
    }

    .gaurs-header {
        margin-bottom: 40px;
        text-align: center;
    }

    .gaurs-header img {
        width: 140px;
        height: auto;
        margin-bottom: 25px;
    }

    .gaurs-header h4 {
        font-size: 26px;
        font-weight: 600;
        color: var(--dark-color);
        margin-bottom: 8px;
    }

    .gaurs-header p {
        font-size: 15px;
        color: var(--text-light);
        font-weight: 400;
    }

    .gaurs-form-group {
        margin-bottom: 25px;
    }

    .gaurs-form-group label {
        display: block;
        font-size: 14px;
        font-weight: 500;
        margin-bottom: 8px;
        color: var(--text-color);
    }

    .gaurs-input {
        height: 50px;
        border: 1px solid var(--border-color);
        border-radius: 8px;
        padding: 12px 16px;
        font-size: 15px;
        transition: var(--transition);
        width: 100%;
    }

    .gaurs-input:focus {
        border-color: var(--accent-color);
        box-shadow: 0 0 0 3px rgba(139, 195, 74, 0.2);
        outline: none;
    }

    .gaurs-button {
        background-color: var(--primary-color);
        color: white;
        border: none;
        border-radius: 8px;
        padding: 14px;
        font-size: 16px;
        font-weight: 600;
        width: 100%;
        cursor: pointer;
        transition: var(--transition);
        margin-bottom: 20px;
    }

    .gaurs-button:hover {
        background-color: var(--dark-color);
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(46, 125, 50, 0.2);
    }

    .gaurs-divider {
        display: flex;
        align-items: center;
        margin: 25px 0;
        color: var(--text-light);
        font-size: 14px;
    }

    .gaurs-divider::before,
    .gaurs-divider::after {
        content: "";
        flex: 1;
        border-bottom: 1px solid var(--border-color);
    }

    .gaurs-divider::before {
        margin-right: 10px;
    }

    .gaurs-divider::after {
        margin-left: 10px;
    }

    .gaurs-link {
        text-align: center;
        margin-top: 8px;
    }

    .gaurs-link a {
        color: var(--primary-color);
        text-decoration: none;
        font-weight: 500;
        font-size: 15px;
        transition: var(--transition);
    }

    .gaurs-link a:hover {
        text-decoration: underline;
        color: var(--dark-color);
    }

    .gaurs-popup {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background-color: rgba(0, 0, 0, 0.6);
        display: none;
        align-items: center;
        justify-content: center;
        z-index: 1000;
    }

    .gaurs-popup.show {
        display: flex;
    }

    .gaurs-popup-content {
        background-color: white;
        padding: 40px;
        border-radius: 16px;
        text-align: center;
        max-width: 450px;
        width: 90%;
        box-shadow: var(--shadow);
    }

    .gaurs-popup-icon {
        font-size: 60px;
        color: var(--primary-color);
        margin-bottom: 25px;
    }

    .gaurs-popup-title {
        font-size: 24px;
        font-weight: 600;
        margin-bottom: 15px;
        color: var(--dark-color);
    }

    .gaurs-popup-message {
        font-size: 16px;
        color: var(--text-light);
        margin-bottom: 30px;
        line-height: 1.6;
    }

    .popup-details {
        text-align: left;
        margin-bottom: 30px;
        border-top: 1px solid var(--border-color);
        padding-top: 20px;
    }

    .popup-item {
        display: flex;
        justify-content: space-between;
        margin-bottom: 15px;
        padding-bottom: 15px;
        border-bottom: 1px solid var(--border-color);
    }

    .popup-item span:first-child {
        font-weight: 500;
        color: var(--text-color);
    }

    .popup-item span:last-child {
        color: var(--text-light);
    }

    .gaurs-popup-button {
        background-color: var(--primary-color);
        color: white;
        border: none;
        border-radius: 8px;
        padding: 12px 30px;
        font-size: 15px;
        font-weight: 500;
        cursor: pointer;
        transition: var(--transition);
        min-width: 120px;
    }

    .gaurs-popup-button:hover {
        background-color: var(--dark-color);
        transform: translateY(-2px);
    }
</style>

<!-- Ticket Form -->
<form class="gaurs-form" id="ticketForm">
    <div class="gaurs-header">
        <img src="/documents/d/asset-library-42997/logo-1-1" alt="GAURS Logo">
        <h4><liferay-ui:message key="Submit a Ticket" /></h4>
        <p><liferay-ui:message key="We'll get back to you shortly" /></p>
    </div>

    <div class="gaurs-form-group">
        <label for="name"><liferay-ui:message key="Full Name" /></label>
        <input type="text" class="gaurs-input" id="name" placeholder="<liferay-ui:message key='Enter Your Full Name' />" required>
    </div>

    <div class="gaurs-form-group">
        <label for="emailTicket"><liferay-ui:message key="Email Address" /></label>
        <input type="email" class="gaurs-input" id="emailTicket" placeholder="<liferay-ui:message key='Email Address' />" required>
    </div>

    <div class="gaurs-form-group">
        <label for="department"><liferay-ui:message key="Department" /></label>
        <select id="department" class="gaurs-input" required>
            <option value="" disabled selected><liferay-ui:message key="Please Select Department" /></option>
            <option value="HR">HR</option>
            <option value="IT">IT</option>
            <option value="Finance"><liferay-ui:message key="finance" /></option>
            <option value="Marketing"><liferay-ui:message key="marketing" /></option>
            <option value="Sales"><liferay-ui:message key="sales" /></option>
        </select>
    </div>

    <div class="gaurs-form-group">
        <label for="ticketTitle"><liferay-ui:message key="Ticket Title" /></label>
        <input type="text" class="gaurs-input" id="ticketTitle" 
               placeholder="<liferay-ui:message key='Describe your issue briefly (max 255 characters)' />" 
               maxlength="255" required>
        <small class="character-count" style="display: block; text-align: right; color: var(--text-light); margin-top: 5px;">
            <span id="charCount">255</span> characters remaining
        </small>
    </div>
    
    <button type="submit" class="gaurs-button"><liferay-ui:message key="Submit Ticket" /></button>

    <div class="gaurs-link">
        <a href="/group/guest/login"><liferay-ui:message key="Back to Login" /></a>
    </div>
</form>


<div class="gaurs-popup" id="successPopup">
    <div class="gaurs-popup-content">
        <div class="gaurs-popup-icon">
            <i class="fas fa-check-circle"></i>
        </div>
        <h3 class="gaurs-popup-title"><liferay-ui:message key="Ticket Submitted Successfully!" /></h3>
        <p class="gaurs-popup-message"><liferay-ui:message key="Your ticket has been submitted successfully. We'll get back to you soon." /></p>
        
        <div class="popup-details">
            <div class="popup-item">
                <span>Name of Applicant:</span> <span id="applicant_name"></span>
            </div>
            <div class="popup-item">
                <span>Name of Department:</span> <span id="department_name"></span>
            </div>
            <div class="popup-item">
                <span>Reference Number:</span> <span id="reference_number"></span>
            </div>
        </div>
        
        <button type="button" class="gaurs-popup-button" id="closePopup"><liferay-ui:message key="Close" /></button>
    </div>
</div>

<script>
$(document).ready(function() {
    $('#ticketTitle').on('input', function() {
        var maxLength = 255;
        var currentLength = $(this).val().length;
        var remaining = maxLength - currentLength;
        $('#charCount').text(remaining);
        
        if (remaining < 0) {
            $(this).val($(this).val().substring(0, maxLength));
            $('#charCount').text(0);
        }
    });

    $('#ticketForm').on('submit', function(e) {
        if ($('#ticketTitle').val().length > 255) {
            alert('Ticket title must be 255 characters or less');
            return false;
        }
        
        e.preventDefault();
        $('#successPopup').addClass('show');
    });
    
    $('#closePopup').on('click', function() {
        $('#successPopup').removeClass('show');
    });
});
</script>


<% } %>

                    <%if(friendlyURL.equals("ticket-admin")){ %>

                        <div class="from-content">
                            <div class="container-fluid">
                                <div class="row">
                                    <div class="col-md-2">
                                        <div class="form-group">
                                            <label for="userNameFilter">User Name</label>
                                            <div class="select-wrapper">
                                                <select id="userNameFilter" class="form-control"
                                                onchange="searchTickets();"></select>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-2">
                                        <div class="form-group">
                                            <label for="departmentFilter">Department</label>
                                            <div class="select-wrapper">
                                                <select id="departmentFilter" class="form-control"
                                                onchange="searchTickets();"></select>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-2">
                                        <div class="form-group">
                                            <label for="priorityFilter">Priority</label>
                                            <div class="select-wrapper">
                                                <select id="priorityFilter" class="form-control"
                                                onchange="searchTickets();"></select>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-2">
                                        <div class="form-group">
                                            <label for="statusFilter">Ticket Status</label>
                                            <div class="select-wrapper">
                                                <select id="statusFilter" class="form-control"
                                                onchange="searchTickets();"></select>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-2">
                                        <div class="form-group">
                                            <label for="assignedToFilter">Assigned To</label>
                                            <div class="select-wrapper">
                                                <select id="assignedToFilter" class="form-control"
                                                onchange="searchTickets();"></select>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-2">
                                        <div class="form-group">
                                            <label for="ticketIdFilter">Ticket ID</label>
                                            <div class="select-wrapper">
                                                <select id="ticketIdFilter" class="form-control"
                                                onchange="searchTickets();"></select>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="form-detail">
                            <div class="container-fluid">
                                <div class="row">
                                    <div class="col-md-12">
                                        <div class="d-flex align-items-center justify-content-between dashboard-header">
                                            <div>
                                                <h4 class="page-title"><strong>Tickets</strong></h4>
                                            </div>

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

                                        <div id="dataTable">
                                            <!-- here data will append -->
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- div for pagination -->
                        <div id="wrapper">
                            <div id="entryCount" class="entry-count"></div>
                            <div id="pagination">
                            </div>
                        </div>

                        <!-- Style for cards and pagination -->
                        <style>
                        
                            .filter-container {
                                display: flex;
                                gap: 34px;
                                align-items: center;
                                margin-top: 15px;
                                flex-wrap: wrap;
                            }

                            .filter-group {
                                display: flex;
                                flex-direction: column;
                            }

                            label {
                                font-weight: bold;
                                margin-bottom: 5px;
                            }

                            select {
                                width: 156px;
                                margin: 5px 0px 6px 1px;
                                border: none;
                                display: inline-flex;
                                align-items: center;
                                padding: 5px 10px;
                                white-space: nowrap;
                            }

                            .page-title {
                                font-size: 14px;
                                font-weight: 500;
                                line-height: 16.8px;
                                padding-top: 25px;
                            }

                            .page-title {
                                position: relative;
                            }

                            .date-filter {
                                display: flex;
                                align-items: center;
                                gap: 8px;
                                padding: 10px 16px;
                                border: 1px solid #d1d1d1;
                                border-radius: 8px;
                                background: white;
                                cursor: pointer;
                                font-size: 14px;
                                font-weight: 500;
                                transition: 0.3s;
                                position: relative;
                            }

                            .dropdown-menu {
                                display: none;
                                position: absolute;
                                top: 110%;
                                left: 0;
                                background: white;
                                border: 1px solid #d1d1d1;
                                border-radius: 8px;
                                width: 150px;
                                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
                                z-index: 10;
                            }

                            .dropdown-menu ul {
                                list-style: none;
                                margin: 0;
                                padding: 8px 0;
                            }

                            .dropdown-menu ul li {
                                padding: 10px 16px;
                                cursor: pointer;
                                font-size: 14px;
                            }

                            .task-card {
                                display: flex;
                                justify-content: space-between;
                                align-items: flex-start;
                                background: white;
                                padding: 16px;
                                box-shadow: 0px 0px 23px 4px rgba(0, 0, 0, 0.1);
                                border-left: 8px solid #FF8585;
                                margin-top: 15px;
                            }

                            .task-left {
                                flex: 1;
                                padding-right: 20px;
                                margin-right: 195px;
                            }

                            .user-info {
                                font-size: 14px;
                                margin-bottom: 8px;
                            }

                            .user-name {
                                font-weight: bold;
                            }

                            .user-id {
                                color: gray;
                                margin-left: 10px;
                            }

                            .department {
                                margin-left: 10px;
                            }

                            .task-title {
                                font-weight: bold;
                                font-size: 16px;
                            }

                            .priority {
                                font-size: 14px;
                                padding: 2px 6px;
                                border-radius: 4px;
                            }

                            .priority.low {
                                color: #73BD1B;
                                border: none;
                            }

                            .priority.normal {
                                color: #E1EAF9;
                                border: none;
                            }

                            .priority.high {
                                color: #FF8585;
                                border: none;
                            }

                            .task-right {
                                align-items: flex-end;
                                margin-right: 0px;
                            }

                            .dates {
                                font-size: 14px;
                                margin-bottom: 10px;
                                display: flex;
                                justify-content: space-between;
                            }

                            .task-right .dates input {
                                border: none;
                            }

                            .task-right .dates .form-control {
                                padding: 0 20px 0 0;
                            }

                            .controls {
                                display: flex;
                                flex-wrap: wrap;
                                gap: 12px;
                                align-items: center;
                            }

                            label {
                                font-size: 14px;
                            }

                            .dropdown {
                                padding: 6px 10px;
                                border-radius: 4px;
                                font-size: 14px;
                                cursor: pointer;
                            }

                            .priority-dropdown {
                                background-color: #6ebf4b;
                                color: white;
                                padding: 4px 6px 6px 2px;
                                margin: 10px 9px
                            }

                            .status-dropdown {
                                background-color: #FF8585;
                                color: white;
                                padding: 7px 0px 7px 2px;
                                margin: 10px 0px;
                                width: 137px;
                            }

                            .ticket-status-label {
                                margin: 10px;
                            }

                            .assigned-dropdown {
                                background-color: #FF8585;
                                color: white;
                                width: 364px;
                            }

                            .due-date {
                                margin-left: 95px
                            }

                            .dropdown-wrapper {
                                position: relative;
                                display: inline-block;
                                width: 147px;
                            }

                            .dropdown-text {
                                display: flex;
                                align-items: center;
                                padding: 0px 4px 0px 10px;
                                background-color: #fff;
                                border: 1px solid #ccc;
                                border-radius: 4px;
                                cursor: pointer;
                            }

                            .dropdown-icon svg {
                                margin-left: 10px;
                                width: 14px;
                                height: 16px;
                            }

                            /* .date-selector:focus {
                                border-color: #aaa;
                            } */

                            /* .date-selector {
                                border: none;
                                padding: 1px 2px 1px 2px;
                                width: 116px;
                                margin: 5px 1px 5px 2px;

                            } */

                            .date-selector:focus {
                                outline: none;
                            }

                            .priority-dropdown:focus {
                                outline: none;
                            }

                            .status-dropdown:focus {
                                outline: none;
                            }

                            .assigned-dropdown:focus {
                                outline: none;
                            }

                            .due-date svg {
                                height: 15px;
                                width: 14px;
                                line-height: normal;
                            }

                            .select-box {
                                background-color: #FF8585;
                                color: white;
                                font-size: 16px;
                                padding: 8px;
                                border: none;
                                border-radius: 5px;
                                padding: 3px 6px 6px 2px;
                                width: 150px;
                                margin: 10px 9px;
                            }

                            .select-box:focus {
                                outline: none;
                            }

                            option {
                                background-color: #fff;
                                color: #000000;
                            }

                            .normal-option {
                                color: #000000;
                            }

                            .task-card.low {
                                border-left: 8px solid #6ebf4b;
                            }

                            .task-card.normal {
                                border-left: 8px solid #E1EAF9;
                            }

                            .task-card.open {
                                border-left: 8px solid #00BAFF;
                            }

                            input[type="date"] {
                                appearance: none !important;
                                padding-right: 9px;
                                text-align: right;
                                width: 112px;
                                position: relative;
                                top: 1px;
                                height:23px;
                            }

                            .due-date {
                                display: flex;
                                align-items: center;
                                gap:8px;
                            }

                            .custom-dropdown {
                                border: 1px solid #EFEFEF;
                                margin-left: 5px;
                            }

                            .recent-ticket-list {
                                text-align: center;
                                padding: 98px 40px;
                            }


                            /*For Pagination*/
                            #pagination {
                                display: flex;
                                justify-content: center;
                                /* Center pagination */
                                align-items: center;
                                /* Add some space above the pagination */
                                margin-right: 15px;

                            }

                            #pagination button {
                                border: 1px solid #e0e0e0;
                                border-radius: 6px;
                                padding: 5px 12px;
                                margin: 0 2px;
                                font-size: 13px;
                                background-color: #fff;
                                color: #333;
                                /* Dark text for better readability */
                                cursor: pointer;
                                transition: background-color 0.3s ease, transform 0.3s ease;
                            }

                            #pagination button:hover {
                                background-color: #f1f1f1;
                                /* Light gray background on hover */
                                transform: translateY(-2px);
                                /* Slight lift effect on hover */
                            }

                            #pagination button:disabled {
                                background-color: #f9f9f9;
                                color: #ccc;
                                cursor: not-allowed;
                                border-color: #d3d3d3;
                            }

                            #pagination button:active {
                                background-color: #e0e0e0;
                                /* Darker background on click */
                                transform: translateY(0);
                                /* Remove lift effect */
                            }

                            #entryCount {
                                font-size: 14px;
                                color: #333;
                                font-weight: bold;
                                margin-left: 18px;
                            }

                            #wrapper {
                                display: flex;
                                justify-content: space-between;
                            }

                            #pagination {
                                display: flex;
                                gap: 10px;
                                
                            }
                            button svg {
                                width: 19px;
                                height: 19px;
                            }
                        </style>

                        <%} %> 
                      