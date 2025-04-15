<%@page import="com.gaurs.admin.dashboard.web.portlet.ProjectCategoryDataResourceCommand"%>
<%@ include file="/init.jsp" %>
<%@ include file="/js/common-js.jsp" %>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>


<style>
.gaur-dashboard-header {
    display: flex;
    justify-content: space-between;
    align-items: baseline;
    }

    .gaur-dashboard-header .dashboard-title{
        font-weight: var(--font-weight-normal);
        font-size: var(--font-size-base);
    }
    .main-box {
        display: flex;
        justify-content: space-between;
    }

    .main-box .right {
        text-align: right;
    }

    .main-box .right .sub-text {
        color: #8E8E8E;
        font-size: var(--font-size-sm);
    }

    .main-box .right .count-number {
        font-weight: 500;
        line-height: 30px;
        font-size: var(--font-size-lg);
    }

    .card-icon {
        font-size: var(--h1-font-size);
        margin-right: 10px;
    }

    .chart-placeholder,
    .pie-chart-placeholder {
        height: 300px;
        background-color: #f8f9fa;
        display: flex;
        justify-content: center;
        align-items: center;
        color: #888;
    }

    .custom-card {
        border: 1px solid #eaeaea;
        padding: 15px;
        box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        background-color:var(--white);
    }

    .custom-card .custom-progress {
        background-color:var(--success);
        border-radius: 5px;
        text-align: center;
        margin-top: 30px;
    }

    .custom-progress .text-success {
        display: flex;
        justify-content: center;
        align-items: baseline;
        padding: 2px;
    }

    .custom-card .custom-progress .percentage {
        font-size: var(--font-size-sm);
        font-weight: var(--font-weight-normal);
        color:var(--secondary);
    }

    /* expired box red */
    .custom-card .custom-progress-low {
        background-color: var(--info);
        border-radius: 5px;
        text-align: center;
        margin-top: 30px;
    }

    .custom-progress-low .text-success-low {
        display: flex;
        justify-content: center;
        align-items: baseline;
        padding: 2px;
    }

    .custom-card .custom-progress-low .low-percentage {
        font-size: var(--font-size-sm);
        font-weight: var(--font-weight-normal);
        color: var(--warning);
    }

    /* pi chart */
    #chart-container {
        width: 240px;
        height: 230px;
        position: relative;
    }

    #projectCategoryChart {
        width: 400px;
        height: 380px;
    }

    #chart-container canvas {
        position: absolute;
        top: 0;
        left: 0;
    }

    .center-text {
        position: absolute;
        top: 50%;
        left: 50%;
        transform: translate(-50%, -50%);
        font-size: var(--font-size-sm);
        font-weight: bold;
        color: #666;
        text-align: center;
    }

    .legend-container {
        display: flex;
        justify-content: space-between;
        font-size: var(--font-size-sm);
    }

    .chart-heading h3 {
        margin-top: 0;
        margin-bottom: 20px;
        font-size: var(--font-size-base);
        font-weight: var(--font-weight-normal);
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

    /* graph bar css */
    .analytics-container {
        width: 100%;
        padding: 10px 10px;
        background-color:var(--white);
    }

    .analytics-container .main-heading {
        font-size: var(--font-size-base);
        font-weight: 500;
        line-height:var(--font-size-lg);
    }

    .analytics-container .income-percentage-box {
        display: inline-block;
        background-color:var(--success);
        color:var(--secondary);
        padding: 0px 8px;
        border-radius: 4px;
    }
    .analytics-container .percentage{
        font-size: var(--display1-size);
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
    .analytics-container .summary-box .bottom-box-heading{
        font-size: var(--display1-size);
        color: #000000B2;
    } 

    .analytics-container .summary-box .total-value {
        font-size: var(--font-size-sm);
        font-weight: var(--font-weight-normal);
    }

    /* Recent ticket css  */

    .ticket-container {
        border: 1px solid #00000040;
        border-radius: 5px;
        background-color: var(--white);
    }

    .ticket-container .header {
        border-bottom: 1px solid #ddd;
        padding: 12px;
        font-size: var(--font-size-lg);
        text-align: center;
    }

    .task-container {
        padding: 10px 20px 5px 36px;
        border-bottom: 1px solid #ddd;
    }

    .task-header {
        display: flex;
        justify-content: space-between;
        margin-bottom: 12px;
        align-items: center;
    }

    .task-header .task-left,
    .task-middle,
    .task-right {
        font-size: var(--font-size-sm);
        flex:1;
    }

    .task-header .task-id {
        font-size: var(--font-size-sm);
        color: var(--gray-800);
    }

    .task-header .task-right .task-date {
        color: var(--gray-800);
    }

    .task-body .task-title {
        list-style: none;
        padding: 0;
        display: flex;
        align-items: center;
    }

    .task-body .task-title .low-priority {
        color: var(--primary);
        font-weight: var(--font-weight-semi-bold);
    }
    .task-body .task-title .normal-priority {
        color: #7D9AF0;
        font-weight: var(--font-weight-semi-bold);
    }
    .task-body .task-title .high-priority {
        color: #FF8585;
        font-weight: var(--font-weight-semi-bold);
    }

    .task-container .task-body .task-description {
        color: var(--gray-800);
        font-size: var(--font-size-sm);
        line-height: 1.5;
    }
    
    .gaur-dashboard-header{
    font-weight:var(--font-weight-normal);
    }
    .gaur-dashboard-header .month-btn{
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 10px 20px;
        border-radius: 8px;
        gap: 10px;
        font-size: var(--font-size-base);
        font-weight: 500;
        border: 1px solid #0000001F;
        background: transparent;
    }
    button:focus {
    outline:none;
    }
    
    /*month dropdown*/
            .custom-dropdown {
                    border-radius: 8px;
		            border: 1px solid var(--gray-500);
		            padding: 4px;
		            background-color: var(--white);
                }
            .dropdown-icon svg {
                    margin-left: 10px;
                    width: var(--font-size-sm);
                    height: 16px;
                }

                .date-selector:focus {
                    border-color: #aaa;
                    outline: none;
                }

                .date-selector {
                    border: none;
                    padding: 6px 4px;
                    width: 152px;
                }

                /* recent task svg */
                .ticket-container .ticket-body .recent-ticket-list{
                    padding:40px;
                }
                .ticket-container .ticket-body .recent-ticket-list .empty-task-heading{
                    color: #0000005e;
                    font-size: 32px;
                    font-weight: var(--font-weight-normal);
                }
                .ticket-container .ticket-body .recent-ticket-list span{
                    font-size: var(--h1-font-size);
                    color: #00000061;
                }
                
                /* category chart svg */
                .card-body .outer-line .category-main-heading{
                    color: #0000005e;
                    font-size: 26px;
                    font-weight: var(--font-weight-normal);
                }
                .card-body .outer-line span{
                    font-size: var(--font-size-lg);
                    color: #00000061;
                }
</style>
<section class="outer-main">
    <div class="form-content">
        <div class="container-fluid">
            <div class="row">
                <div class="col-md-12">
                    <div class="gaur-dashboard-header">
                        <h3 class="dashboard-title">Dashboard</h3>
                        <!--   <button class="month-btn">
                            <span>
                                <svg width="14" height="15" viewBox="0 0 14 15" fill="none"
                                    xmlns="http://www.w3.org/2000/svg">
                                    <path
                                        d="M13.375 5.375H0.625M10.5417 1.125V2.54167M3.45833 1.125V2.54167M11.25 7.5H9.83333M7.70833 7.5H6.29167M4.16667 7.5H2.75M11.25 9.625H9.83333M7.70833 9.625H6.29167M4.16667 9.625H2.75M11.25 11.75H9.83333M7.70833 11.75H6.29167M4.16667 11.75H2.75M11.1083 13.875H2.89167C2.09826 13.875 1.70152 13.875 1.3985 13.7206C1.13195 13.5848 0.915205 13.368 0.779417 13.1015C0.625001 12.7985 0.625 12.4017 0.625 11.6083V4.80833C0.625 4.01492 0.625001 3.61822 0.779417 3.31518C0.915205 3.04861 1.13195 2.83189 1.3985 2.69608C1.70152 2.54167 2.09826 2.54167 2.89167 2.54167H11.1083C11.9017 2.54167 12.2984 2.54167 12.6015 2.69608C12.8681 2.83189 13.0848 3.04861 13.2206 3.31518C13.375 3.61822 13.375 4.01492 13.375 4.80833V11.6083C13.375 12.4017 13.375 12.7985 13.2206 13.1015C13.0848 13.368 12.8681 13.5848 12.6015 13.7206C12.2984 13.875 11.9017 13.875 11.1083 13.875Z"
                                        stroke="black" stroke-linecap="round" />
                                </svg>
                            </span> This Month
                            <span>
                                <svg width="18" height="17" viewBox="0 0 18 17" fill="none"
                                    xmlns="http://www.w3.org/2000/svg">
                                    <path
                                        d="M4.54243 6.87799C4.2658 7.15461 4.2658 7.60312 4.54243 7.87973L8.00773 11.3416C8.56108 11.8944 9.45769 11.8942 10.0108 11.3412L13.4747 7.87718C13.7514 7.60057 13.7514 7.15206 13.4747 6.87544C13.1981 6.59881 12.7496 6.59881 12.473 6.87544L9.50819 9.84025C9.23159 10.1169 8.78307 10.1169 8.50647 9.84025L5.54416 6.87799C5.26754 6.60137 4.81905 6.60137 4.54243 6.87799Z"
                                        fill="black" />
                                </svg>
                            </span>
                        </button> -->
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
                    <div class="custom-card">
                        <div class="main-box">
                            <div class="left">
                                <svg width="37" height="33" viewBox="0 0 37 33" fill="none"
                                    xmlns="http://www.w3.org/2000/svg">
                                    <rect width="37" height="33" rx="4" fill="#F2F1F8" />
                                    <path fill-rule="evenodd" clip-rule="evenodd"
                                        d="M24 24.9412H12V9.05881H20V13.2941H24V24.9412ZM21 9.27799L23.793 12.2353H21V9.278V9.27799ZM24.561 11.5513L21.646 8.46481C21.362 8.16519 20.985 8 20.585 8H11V26H25V12.6747C25 12.2512 24.844 11.852 24.561 11.5513L24.561 11.5513ZM14 19.6471H21V18.5882H14V19.6471ZM14 15.4118H22V14.3529H14V15.4118ZM14 21.7647H18V20.7059H14V21.7647ZM14 17.5294H20V16.4706H14V17.5294ZM14 13.2941H18V12.2353H14V13.2941Z"
                                        fill="url(#paint0_linear_1245_593)" />
                                    <defs>
                                        <linearGradient id="paint0_linear_1245_593" x1="18" y1="8" x2="18" y2="26"
                                            gradientUnits="userSpaceOnUse">
                                            <stop stop-color="#262262" />
                                            <stop offset="1" stop-color="#4E45C8" />
                                        </linearGradient>
                                    </defs>
                                </svg>
                            </div>
                            <div class="right">
                                <div>
                                    <p class="count-number mb-0" id="totalProjects"><strong></strong></p>
                                    <span class="sub-text">Total Active Project</span>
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
                </div>
                <div class="col-md-3 mt-4">
                    <div class="custom-card">
                        <div class="main-box">
                            <div class="left">
                                <svg width="37" height="33" viewBox="0 0 37 33" fill="none"
                                    xmlns="http://www.w3.org/2000/svg">
                                    <rect width="37" height="33" rx="4" fill="#F2F1F9" />
                                    <path fill-rule="evenodd" clip-rule="evenodd"
                                        d="M16.8145 12L20.8145 16V26H9.81445V12H16.8145ZM15.9855 14H11.8145V24H18.8145V16.829L15.9855 14ZM19.8145 9L23.8145 13V23L21.8145 23V13.829L18.9855 11L12.8145 11V9H19.8145ZM22.8145 6L26.8145 10V20L24.8145 20V10.829L21.9855 8L15.8145 7.99997V6H22.8145Z"
                                        fill="url(#paint0_linear_1245_600)" />
                                    <defs>
                                        <linearGradient id="paint0_linear_1245_600" x1="18.3145" y1="6" x2="18.3145"
                                            y2="26" gradientUnits="userSpaceOnUse">
                                            <stop stop-color="#262262" />
                                            <stop offset="1" stop-color="#4E45C8" />
                                        </linearGradient>
                                    </defs>
                                </svg>
                            </div>
                            <div class="right">
                                <div>
                                    <p class="count-number mb-0"><strong>140</strong></p>
                                    <span class="sub-text">Total Archived Project</span>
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
                </div>
                <div class="col-md-3 mt-4">
                    <div class="custom-card">
                        <div class="main-box">
                            <div class="left">
                                <svg width="37" height="33" viewBox="0 0 37 33" fill="none"
                                    xmlns="http://www.w3.org/2000/svg">
                                    <rect width="37" height="33" rx="4" fill="#F2F1F9" />
                                    <path fill-rule="evenodd" clip-rule="evenodd"
                                        d="M16.8576 8.67652C16.7487 8.6801 16.6662 8.70338 16.61 8.74277C16.5784 8.76426 16.5538 8.7929 16.5397 8.82692C16.5221 8.86452 16.5151 8.90928 16.5169 8.9612C16.5204 9.11339 16.5994 9.31213 16.7505 9.54131L16.7522 9.54489L17.2422 10.3399C17.4389 10.6586 17.6444 10.9844 17.9009 11.2225C18.1467 11.4517 18.4471 11.6075 18.8422 11.6093C19.2708 11.6111 19.5834 11.4481 19.8381 11.2064C20.1015 10.954 20.3105 10.6084 20.516 10.2629L21.0693 9.33541C21.1729 9.09549 21.2098 8.93614 21.1869 8.84124C21.1729 8.78574 21.1132 8.75709 21.0095 8.75172C20.9867 8.74993 20.9656 8.74993 20.9428 8.75172C20.9182 8.75172 20.8919 8.75351 20.8655 8.75709C20.8515 8.75888 20.8357 8.75709 20.8234 8.75351C20.7742 8.75709 20.7233 8.75351 20.6723 8.74456L20.862 7.89052C19.4587 8.11611 18.4084 7.05258 16.9243 7.67745L17.0315 8.68368C16.9683 8.68548 16.9103 8.68368 16.8576 8.67652ZM18.5946 21.2455C19.3287 21.2455 19.9241 21.8525 19.9241 22.6009C19.9241 23.3493 19.3287 23.9562 18.5946 23.9562C17.8605 23.9562 17.2651 23.3493 17.2651 22.6009C17.2651 21.8525 17.8605 21.2455 18.5946 21.2455ZM11.3234 16.3253C11.3006 16.3289 11.276 16.3307 11.2532 16.3307C11.2286 16.3307 11.2058 16.3289 11.1829 16.3253H10.2117C10.1994 16.3253 10.1889 16.3289 10.1801 16.3343L10.1731 16.3432C10.1625 16.354 10.1555 16.3683 10.1555 16.3826V18.5992C10.1555 18.6117 10.159 18.6225 10.1643 18.6314L10.1713 18.6386C10.1818 18.6493 10.1959 18.6565 10.2099 18.6565H11.4148C11.4341 18.6529 11.4552 18.6529 11.4762 18.6529C11.4973 18.6529 11.5166 18.6547 11.5377 18.6565H25.6831C25.7024 18.6529 25.7235 18.6529 25.7446 18.6529C25.7657 18.6529 25.785 18.6547 25.8061 18.6565H26.7896C26.8054 18.6565 26.8195 18.6511 26.83 18.6404C26.8405 18.6296 26.8458 18.6153 26.8458 18.5992V16.3826C26.8458 16.3683 26.8388 16.354 26.8282 16.3432C26.8177 16.3325 26.8036 16.3253 26.7896 16.3253H11.3234ZM13.6049 15.4122C13.5909 15.3656 13.5821 15.3173 13.5768 15.2636C13.5944 13.8653 13.3836 13.6038 14.8291 12.782C15.3577 12.4812 16.7224 12.3792 17.3178 11.9817C17.4091 11.808 17.5092 11.4947 17.5707 11.3085L17.5759 11.2906C17.3582 11.0507 17.179 10.7678 17.0069 10.4903L16.5169 9.69529C16.3377 9.42314 16.2447 9.17248 16.2394 8.96837C16.2359 8.87168 16.2534 8.78395 16.2868 8.70875C16.3237 8.62818 16.3799 8.56193 16.4554 8.51001C16.4905 8.48495 16.5309 8.46525 16.5748 8.44735C16.5432 8.01585 16.5309 7.47334 16.552 7.01857C16.5625 6.91114 16.5836 6.80192 16.6117 6.69449C16.7909 6.04098 17.3424 5.57009 17.9729 5.34807C18.2785 5.24065 18.1608 4.98461 18.4699 5.00073C19.2023 5.04191 20.3316 5.52175 20.7654 6.03203C21.3731 6.74642 21.2168 7.62732 21.1957 8.49927C21.331 8.54224 21.4188 8.62997 21.4539 8.77142C21.4925 8.92898 21.4504 9.15099 21.3187 9.45358C21.3169 9.45895 21.3134 9.46432 21.3099 9.46969L20.7514 10.4079C20.5353 10.7696 20.3176 11.133 20.026 11.4105L20.012 11.4249C20.0401 11.466 20.0699 11.5108 20.1015 11.5591C20.1981 11.7042 20.3088 11.8689 20.4106 11.9978C21.0183 12.3828 22.3549 12.4866 22.8765 12.7838C24.206 13.5394 23.8776 13.944 23.9725 15.2654C23.9672 15.3191 23.9584 15.3692 23.9444 15.414H26.7878C27.0495 15.414 27.2884 15.5232 27.4605 15.6987C27.6326 15.8741 27.7398 16.1176 27.7398 16.3844V18.601C27.7398 18.8678 27.6326 19.1095 27.4605 19.2849L27.4588 19.2867C27.2866 19.4622 27.0495 19.5714 26.7878 19.5714H26.1907V26.2623C26.1907 26.4647 26.1099 26.6491 25.9782 26.7834C25.8482 26.9158 25.6673 27 25.4671 27H11.7502C11.55 27 11.3691 26.9176 11.2374 26.7834C11.2251 26.7708 11.2128 26.7583 11.2023 26.744C11.0916 26.6151 11.0249 26.445 11.0249 26.2605V19.5696H10.2117C9.95 19.5696 9.71114 19.4604 9.53902 19.2849C9.52848 19.2742 9.51794 19.2635 9.50916 19.2509C9.35461 19.079 9.25977 18.8499 9.25977 18.5992V16.3826C9.25977 16.1158 9.3669 15.8723 9.53902 15.6969C9.54956 15.6861 9.56185 15.6754 9.57415 15.6647C9.74451 15.5071 9.96756 15.4122 10.2117 15.4122C11.3428 15.4122 12.4738 15.4122 13.6049 15.4122ZM11.9259 19.5696V26.0833H25.2967V19.5696H11.9259ZM17.8447 12.868C17.597 12.5815 17.5759 12.2807 17.8447 11.962C18.1555 12.0426 18.4383 12.1786 18.7 12.3631C18.7562 12.338 18.8212 12.3273 18.8862 12.3326C19.1584 12.1357 19.5061 12.0569 19.8082 11.9083C20.17 12.2682 20.1314 12.5994 19.7749 12.9074C19.5764 12.8608 19.3867 12.7892 19.2058 12.6961C19.2005 12.7426 19.1882 12.7946 19.1672 12.8519L19.5623 14.7658C19.8644 14.1213 20.1771 13.0954 20.2561 12.2628C20.1244 12.1124 19.9839 11.9029 19.8644 11.7221C19.8381 11.6809 19.8117 11.6433 19.7871 11.6057C19.5307 11.7812 19.2251 11.8904 18.8422 11.8886C18.4155 11.8868 18.0853 11.7382 17.8095 11.5108C17.7323 11.7471 17.6181 12.0694 17.5092 12.2252C17.5004 12.2359 17.4916 12.2467 17.4811 12.2556C17.6251 13.1616 17.936 14.1446 18.2188 14.7676L18.6139 12.8536C18.556 12.7552 18.5331 12.6692 18.5366 12.5976C18.3224 12.7283 18.0888 12.8125 17.8447 12.868Z"
                                        fill="url(#paint0_linear_1254_13)" />
                                    <defs>
                                        <linearGradient id="paint0_linear_1254_13" x1="18.4998" y1="5" x2="18.4998"
                                            y2="27" gradientUnits="userSpaceOnUse">
                                            <stop stop-color="#262262" />
                                            <stop offset="1" stop-color="#4E45C8" />
                                        </linearGradient>
                                    </defs>
                                </svg>
                            </div>
                            <div class="right">
                                <div>
                                    <p class="count-number mb-0" id="internalConsultantCount"><strong></strong></p>
                                    <span class="sub-text">Total Internal Consultant</span>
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
                </div>
                <div class="col-md-3 mt-4">
                    <div class="custom-card">
                        <div class="main-box">
                            <div class="left">

                                <svg width="37" height="33" viewBox="0 0 37 33" fill="none"
                                    xmlns="http://www.w3.org/2000/svg">
                                    <rect width="37" height="33" rx="4" fill="#F1F1F7" />
                                    <path fill-rule="evenodd" clip-rule="evenodd"
                                        d="M18.0484 15.3767C18.2096 15.4108 18.3738 15.428 18.5384 15.4279C19.0123 15.4376 19.4777 15.2981 19.8718 15.028C19.9822 14.948 20.0874 14.8606 20.1868 14.7666L20.3651 14.5957C20.9351 14.0402 21.3451 13.6403 21.2651 12.6696C21.2604 12.6053 21.2762 12.5411 21.3101 12.4868C21.3513 12.4229 21.4154 12.3784 21.4886 12.363C21.5617 12.3476 21.6378 12.3626 21.7001 12.4047C21.733 12.427 21.7682 12.4453 21.8051 12.4594C21.8298 12.4691 21.8555 12.4755 21.8818 12.4782C21.9285 12.4782 21.9268 12.4987 21.9351 12.4919C21.9435 12.4851 21.9351 12.4663 21.9568 12.4167L22.2335 11.6066C22.262 11.5227 22.2684 11.4324 22.2518 11.3452C22.2488 11.3328 22.2418 11.322 22.2318 11.3144C22.1989 11.3014 22.1634 11.2972 22.1285 11.3024C21.9979 11.3196 21.8745 11.3734 21.7718 11.458C21.7405 11.4823 21.7048 11.4999 21.6666 11.5096C21.6285 11.5193 21.5889 11.5209 21.5501 11.5143C21.513 11.5078 21.4774 11.4937 21.4457 11.4728C21.4139 11.452 21.3865 11.4249 21.365 11.393C21.3436 11.3612 21.3286 11.3253 21.3209 11.2874C21.3132 11.2496 21.3129 11.2105 21.3201 11.1726C21.5235 9.95062 21.4318 9.15594 21.1801 8.61761C20.982 8.21161 20.6626 7.8811 20.2684 7.67425C19.6738 8.15918 18.9484 8.44548 18.1901 8.49456C17.6011 8.53222 17.0336 8.73564 16.55 9.08245C16.272 9.26627 16.0592 9.53718 15.9433 9.85492C15.8358 10.2089 15.8278 10.5868 15.92 10.9453C15.9318 10.9966 15.9299 11.0502 15.9144 11.1005C15.8989 11.1508 15.8704 11.1959 15.832 11.2309C15.7935 11.266 15.7466 11.2897 15.696 11.2996C15.6455 11.3094 15.5933 11.3051 15.545 11.2871L15.3433 11.2119C15.125 11.1332 14.9683 11.0939 14.9133 11.2033C14.8813 11.4887 14.8965 11.7776 14.9583 12.0578C14.9808 12.2059 15.0548 12.3407 15.1667 12.4372C15.1953 12.4531 15.2274 12.4613 15.26 12.4611C15.3165 12.4601 15.3726 12.4509 15.4267 12.4338C15.4535 12.4241 15.4816 12.4189 15.51 12.4184C15.547 12.4175 15.5838 12.4241 15.6183 12.4378C15.6528 12.4514 15.6844 12.472 15.7111 12.4981C15.7379 12.5243 15.7594 12.5557 15.7744 12.5904C15.7893 12.6251 15.7975 12.6625 15.7983 12.7004C15.8217 13.6916 16.2533 14.0676 16.7784 14.5358L17 14.7358C17.3019 15.0232 17.6598 15.2416 18.0501 15.3767H18.0484ZM18.5001 21.2095C18.7552 21.2095 19.0046 21.287 19.2168 21.4324C19.4289 21.5777 19.5943 21.7843 19.6919 22.026C19.7895 22.2677 19.8151 22.5337 19.7653 22.7903C19.7155 23.0469 19.5927 23.2826 19.4122 23.4675C19.2318 23.6525 19.002 23.7785 18.7517 23.8296C18.5015 23.8806 18.2421 23.8544 18.0064 23.7543C17.7707 23.6542 17.5692 23.4846 17.4274 23.2671C17.2857 23.0496 17.21 22.7938 17.21 22.5322C17.2105 22.1815 17.3465 21.8454 17.5884 21.5974C17.8302 21.3494 18.1581 21.2099 18.5001 21.2095ZM20.5668 15.187L20.6751 15.3476C20.8418 15.5954 21.0268 15.8774 21.2001 16.0979C22.2318 16.7541 24.4985 16.9319 25.3852 17.4377C27.6419 18.728 26.8186 21.8606 26.9819 24.1165C26.9319 24.6497 26.6369 24.9539 26.0586 25H25.4319L26.1186 19.656C26.1346 19.5656 26.1316 19.4728 26.1097 19.3838C26.0878 19.2947 26.0475 19.2115 25.9916 19.1398C25.9357 19.068 25.8654 19.0094 25.7855 18.9678C25.7057 18.9263 25.618 18.9028 25.5286 18.8989H18.7884C19.0001 17.3112 20.8968 17.3027 20.9434 16.561C20.7033 16.2644 20.4807 15.9534 20.2768 15.6296L20.1984 15.51C19.7497 15.8571 19.2039 16.0471 18.6417 16.0517C17.9553 16.0282 17.2977 15.7626 16.78 15.2998C16.6602 15.7175 16.4924 16.119 16.28 16.4961C16.2636 16.5184 16.2439 16.5379 16.2217 16.5542C16.3 17.207 18.4817 18.041 18.6134 18.9057H11.5832C11.495 18.9107 11.4088 18.9347 11.3302 18.9763C11.2517 19.0178 11.1826 19.0759 11.1275 19.1468C11.0725 19.2176 11.0326 19.2996 11.0106 19.3874C10.9886 19.4751 10.985 19.5667 10.9999 19.656L11.6866 25H11.0532C10.4749 24.9539 10.1799 24.6582 10.1315 24.1165C10.1615 21.7239 9.27652 18.8391 11.7282 17.4377C12.6266 16.925 14.9416 16.7541 15.9517 16.0705C16.1177 15.7033 16.2586 15.3247 16.3733 14.9375C15.8167 14.447 15.355 14.0214 15.2517 13.0319C15.1254 13.0306 15.0015 12.9965 14.8916 12.9328C14.7683 12.8501 14.6623 12.7429 14.5798 12.6176C14.4974 12.4923 14.4402 12.3514 14.4116 12.2031C14.3299 11.836 14.3124 11.457 14.36 11.0837C14.3635 11.0597 14.3697 11.0362 14.3783 11.0136C14.495 10.6718 14.665 10.5471 14.8783 10.5266L14.815 10.4838C14.7283 9.37982 14.9816 7.46404 13.815 7.10173C16.0317 4.29044 18.5817 2.76431 20.5001 5.25944C22.7752 5.38249 23.7068 9.04657 21.9601 10.665L21.9518 10.735C21.9968 10.725 22.0425 10.7181 22.0885 10.7145C22.2298 10.7004 22.3722 10.7283 22.4985 10.7949C22.5685 10.8325 22.6305 10.8841 22.6809 10.9466C22.7313 11.0091 22.769 11.0813 22.7918 11.1589C22.8438 11.3554 22.8392 11.5631 22.7785 11.757L22.4902 12.5961C22.4588 12.7286 22.3884 12.848 22.2885 12.9379C22.1634 13.0309 22.0082 13.0707 21.8551 13.049H21.8335C21.7985 13.9856 21.3468 14.4265 20.7468 15.0109L20.5701 15.1818L20.5601 15.1921L20.5668 15.187Z"
                                        fill="url(#paint0_linear_1254_10)" />
                                    <defs>
                                        <linearGradient id="paint0_linear_1254_10" x1="18.5" y1="4" x2="18.5" y2="25"
                                            gradientUnits="userSpaceOnUse">
                                            <stop stop-color="#262262" />
                                            <stop offset="1" stop-color="#4E45C8" />
                                        </linearGradient>
                                    </defs>
                                </svg>
                            </div>
                            <div class="right">
                                <div>
                                    <p class="count-number mb-0" id="externalConsultantCount"><strong></strong></p>
                                    <span class="sub-text">Total External Consultant</span>
                                </div>
                            </div>
                        </div>
                        <div class="custom-progress-low">
                            <small class="text-success-low">
                                <svg width="8" height="9" viewBox="0 0 8 9" fill="none"
                                    xmlns="http://www.w3.org/2000/svg">
                                    <path d="M4 8V1V8ZM4 8L1 5L4 8ZM4 8L7 5L4 8Z" fill="#EB7383" />
                                    <path d="M4 8V1M4 8L1 5M4 8L7 5" stroke="#EB7383" stroke-width="2"
                                        stroke-linecap="round" stroke-linejoin="round" />
                                </svg>
                                <span class="low-percentage ml-2">4.42%</span></small>
                        </div>
                    </div>
                </div>
                <div class="col-md-3 mt-4">
                    <div class="custom-card">
                        <div class="main-box">
                            <div class="left">
                                <svg width="37" height="33" viewBox="0 0 37 33" fill="none"
                                    xmlns="http://www.w3.org/2000/svg">
                                    <rect width="37" height="33" rx="4" fill="#F2F1F9" />
                                    <path
                                        d="M17.1163 21.1889C16.8184 21.1889 16.5783 20.943 16.5783 20.6415C16.5783 20.3399 16.82 20.094 17.1163 20.094H20.1334C20.4313 20.094 20.6714 20.3399 20.6714 20.6415C20.6714 20.943 20.4298 21.1889 20.1334 21.1889H17.1163ZM12.5308 20.6461C12.4092 20.4605 12.4578 20.21 12.6402 20.0847C12.8226 19.961 13.0688 20.0105 13.1919 20.1961L13.4078 20.5239L14.2665 19.46C14.4063 19.2883 14.6556 19.2636 14.8258 19.4043C14.9945 19.5466 15.0189 19.8002 14.8805 19.9734L13.692 21.4441C13.6661 21.4781 13.6342 21.509 13.5977 21.5338C13.4154 21.6575 13.1691 21.608 13.046 21.4224L12.5308 20.6461ZM12.5308 16.7954C12.4092 16.6098 12.4578 16.3593 12.6402 16.234C12.8226 16.1103 13.0688 16.1598 13.1919 16.3454L13.4078 16.6732L14.2665 15.6092C14.4063 15.4376 14.6556 15.4128 14.8258 15.5536C14.9945 15.6958 15.0189 15.9495 14.8805 16.1227L13.692 17.5934C13.6661 17.6274 13.6342 17.6583 13.5977 17.6831C13.4154 17.8068 13.1691 17.7573 13.046 17.5717L12.5308 16.7954ZM12.5308 12.9431C12.4092 12.7575 12.4578 12.507 12.6402 12.3817C12.8226 12.258 13.0688 12.3075 13.1919 12.4931L13.4078 12.8209L14.2665 11.757C14.4063 11.5853 14.6556 11.5606 14.8258 11.7013C14.9945 11.8436 15.0189 12.0972 14.8805 12.2704L13.692 13.7411C13.6661 13.7751 13.6342 13.806 13.5977 13.8308C13.4154 13.9545 13.1691 13.905 13.046 13.7194L12.5308 12.9431ZM17.1163 13.0359C16.8184 13.0359 16.5783 12.79 16.5783 12.4884C16.5783 12.1869 16.82 11.941 17.1163 11.941H22.6321C22.93 11.941 23.1702 12.1869 23.1702 12.4884C23.1702 12.79 22.9285 13.0359 22.6321 13.0359H17.1163ZM10.2494 7H25.6035C25.9486 7 26.2617 7.14228 26.4866 7.37115C26.7116 7.60003 26.8514 7.91861 26.8514 8.26966V24.7303C26.8514 25.0814 26.7116 25.4 26.4866 25.6288C26.2617 25.8577 25.9486 26 25.6035 26H10.2494C9.90435 26 9.59125 25.8577 9.3663 25.6288C9.13983 25.4031 9 25.0829 9 24.7319V8.2712C9 7.92015 9.13983 7.60003 9.36478 7.37115C9.58973 7.14228 9.90435 7 10.2494 7ZM25.6035 8.0949H10.2494C10.2007 8.0949 10.1567 8.11501 10.1247 8.14748C10.0928 8.17996 10.0731 8.22481 10.0731 8.2743V24.735C10.0731 24.7845 10.0928 24.8293 10.1247 24.8618C10.1567 24.8943 10.2007 24.9144 10.2494 24.9144H25.6035C25.6522 24.9144 25.6963 24.8943 25.7282 24.8618C25.7601 24.8293 25.7799 24.7845 25.7799 24.735V8.2743C25.7799 8.22481 25.7601 8.17996 25.7282 8.14748C25.6947 8.11501 25.6507 8.0949 25.6035 8.0949ZM17.1163 17.1124C16.8184 17.1124 16.5783 16.8665 16.5783 16.565C16.5783 16.2634 16.82 16.0175 17.1163 16.0175H22.6321C22.93 16.0175 23.1702 16.2634 23.1702 16.565C23.1702 16.8665 22.9285 17.1124 22.6321 17.1124H17.1163Z"
                                        fill="url(#paint0_linear_1254_31)" />
                                    <defs>
                                        <linearGradient id="paint0_linear_1254_31" x1="17.9257" y1="7" x2="17.9257"
                                            y2="26" gradientUnits="userSpaceOnUse">
                                            <stop stop-color="#262262" />
                                            <stop offset="1" stop-color="#4E45C8" />
                                        </linearGradient>
                                    </defs>
                                </svg>
                            </div>
                            <div class="right">
                                <div>
                                    <p class="count-number mb-0"><strong>120</strong></p>
                                    <span class="sub-text">Total Completed Task</span>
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
                </div>
                <div class="col-md-3 mt-4">
                    <div class="custom-card">
                        <div class="main-box">
                            <div class="left">

                                <svg width="37" height="33" viewBox="0 0 37 33" fill="none"
                                    xmlns="http://www.w3.org/2000/svg">
                                    <rect width="37" height="33" rx="4" fill="#F2F1F9" />
                                    <path fill-rule="evenodd" clip-rule="evenodd"
                                        d="M15.9328 17.9855C15.7142 17.9855 15.5375 17.7675 15.5375 17.5C15.5375 17.231 15.7142 17.0145 15.9328 17.0145H21.1573C21.3759 17.0145 21.5526 17.2325 21.5526 17.5C21.5526 17.769 21.3759 17.9855 21.1573 17.9855H15.9328ZM17.0034 26.0259C17.264 26.0259 17.4751 26.2439 17.4751 26.5129C17.4751 26.782 17.264 27 17.0034 27H11.0976C10.7951 27 10.5211 26.8732 10.3219 26.6676C10.1228 26.4619 10 26.179 10 25.8666V9.13338C10 8.82104 10.1228 8.53809 10.3219 8.33244C10.5211 8.12679 10.7951 8 11.0976 8H24.5774C24.8799 8 25.1539 8.12834 25.3531 8.33244C25.5522 8.53809 25.675 8.82104 25.675 9.13338V16.8861C25.675 17.1552 25.4639 17.3732 25.2033 17.3732C24.9428 17.3732 24.7316 17.1552 24.7316 16.8861V9.13338C24.7316 9.09009 24.7137 9.04989 24.6852 9.02205C24.6568 8.99268 24.6193 8.97412 24.5774 8.97412H11.0976C11.0557 8.97412 11.0167 8.99268 10.9883 9.02051C10.9613 9.05143 10.9434 9.09009 10.9434 9.13338V25.8651C10.9434 25.9084 10.9613 25.9486 10.9883 25.9764C11.0167 26.0058 11.0557 26.0243 11.0976 26.0243H17.0034V26.0259ZM24.7795 19.4946C24.7032 19.4189 24.6148 19.3833 24.513 19.3848C24.4112 19.3864 24.3243 19.4266 24.2525 19.5055L23.667 20.1348L25.3096 21.7722L25.9011 21.1367C25.9715 21.0625 26.0014 20.9666 25.9999 20.8615C25.9984 20.7579 25.9625 20.6636 25.8906 20.5924L24.7795 19.4946ZM21.7113 25.6285C21.4942 25.6996 21.2786 25.7738 21.0629 25.8465C20.8458 25.9207 20.6302 25.9965 20.4146 26.0707C19.9039 26.2439 19.6179 26.3398 19.558 26.3568C19.4996 26.3753 19.5341 26.1279 19.6629 25.613L20.0687 23.9972L23.1459 20.6914L24.787 22.3227L21.7113 25.6285ZM15.9328 21.4444C15.7142 21.4444 15.536 21.2233 15.536 20.9512C15.536 20.679 15.7142 20.4579 15.9328 20.4579H18.5069C18.7255 20.4579 18.9037 20.679 18.9037 20.9512C18.9037 21.2233 18.7255 21.4444 18.5069 21.4444H15.9328ZM15.9328 14.5343C15.7142 14.5343 15.5375 14.3163 15.5375 14.0488C15.5375 13.7798 15.7142 13.5633 15.9328 13.5633H21.1573C21.3759 13.5633 21.5526 13.7813 21.5526 14.0488C21.5526 14.3179 21.3759 14.5343 21.1573 14.5343H15.9328ZM13.6657 20.2863C13.9742 20.2863 14.2227 20.5445 14.2227 20.8615C14.2227 21.18 13.9727 21.4367 13.6657 21.4367C13.3572 21.4367 13.1086 21.1785 13.1086 20.8615C13.1086 20.5445 13.3587 20.2863 13.6657 20.2863ZM13.6657 16.8815C13.9742 16.8815 14.2227 17.1397 14.2227 17.4567C14.2227 17.7752 13.9727 18.0319 13.6657 18.0319C13.3572 18.0319 13.1086 17.7737 13.1086 17.4567C13.1086 17.1397 13.3587 16.8815 13.6657 16.8815ZM13.6657 13.4767C13.9742 13.4767 14.2227 13.7349 14.2227 14.0519C14.2227 14.3704 13.9727 14.6271 13.6657 14.6271C13.3572 14.6271 13.1086 14.3689 13.1086 14.0519C13.1086 13.7334 13.3587 13.4767 13.6657 13.4767Z"
                                        fill="url(#paint0_linear_1254_35)" />
                                    <defs>
                                        <linearGradient id="paint0_linear_1254_35" x1="18" y1="8" x2="18" y2="27"
                                            gradientUnits="userSpaceOnUse">
                                            <stop stop-color="#262262" />
                                            <stop offset="1" stop-color="#4E45C8" />
                                        </linearGradient>
                                    </defs>
                                </svg>
                            </div>
                            <div class="right">
                                <div>
                                    <p class="count-number mb-0"><strong>120</strong></p>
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
                </div>
                <div class="col-md-3 mt-4">
                    <div class="custom-card">
                        <div class="main-box">
                            <div class="left">
                                <svg width="37" height="33" viewBox="0 0 37 33" fill="none"
                                    xmlns="http://www.w3.org/2000/svg">
                                    <rect width="37" height="33" rx="4" fill="#F1F1F7" />
                                    <path
                                        d="M10.7227 8.429V22.8997H28.7188V25H9.68417C9.11014 25 8.64404 24.5294 8.64404 23.9499V8.429H10.7227ZM28.5814 13.2355C28.8365 13.5724 28.7727 14.0545 28.4391 14.3121L25.6769 16.4371C25.3433 16.6947 24.8657 16.6303 24.6106 16.2935C24.3555 15.9566 24.4193 15.4745 24.7529 15.2169L25.8421 14.3798C23.438 14.142 21.1304 13.4601 19.1025 12.476C16.4466 11.2607 14.1668 9.31733 12.8847 7.16092C12.6688 6.79766 12.7866 6.32543 13.1463 6.10913C13.5061 5.89118 13.9739 6.01006 14.1881 6.37332C15.3182 8.2738 17.3657 10.0059 19.9006 11.236C21.6898 12.1045 23.716 12.7187 25.8274 12.9647L24.8968 12.2052C24.5697 11.9394 24.5174 11.4556 24.7807 11.1253C25.044 10.7951 25.5232 10.7423 25.8503 11.0081L28.5814 13.2355ZM27.8062 19.5347V21.4186H25.4496V19.5347H27.8062ZM23.5917 17.5533V21.417H21.2351V17.5533H23.5917ZM19.3789 16.1894V21.417H17.0223V16.1894H19.3789ZM15.1661 14.1123V21.4186H12.8094V14.1123H15.1661Z"
                                        fill="url(#paint0_linear_1254_42)" />
                                    <defs>
                                        <linearGradient id="paint0_linear_1254_42" x1="18.6909" y1="6" x2="18.6909"
                                            y2="25" gradientUnits="userSpaceOnUse">
                                            <stop stop-color="#262262" />
                                            <stop offset="1" stop-color="#4E45C8" />
                                        </linearGradient>
                                    </defs>
                                </svg>
                            </div>
                            <div class="right">
                                <div>
                                    <p class="count-number mb-0"><strong>20,000</strong></p>
                                    <span class="sub-text">Total Revenue</span>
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
                </div>
                <div class="col-md-3 mt-4">
                    <div class="custom-card">
                        <div class="main-box">
                            <div class="left">
                                <svg width="37" height="33" viewBox="0 0 37 33" fill="none"
                                    xmlns="http://www.w3.org/2000/svg">
                                    <rect width="37" height="33" rx="4" fill="#F0F0F5" />
                                    <path fill-rule="evenodd" clip-rule="evenodd"
                                        d="M15.0872 16.5641C14.9542 16.5419 14.8334 16.473 14.7463 16.3696C14.6591 16.2662 14.6113 16.1351 14.6113 15.9996C14.6113 15.864 14.6591 15.7329 14.7463 15.6295C14.8334 15.5262 14.9542 15.4572 15.0872 15.435H21.3301C21.463 15.4572 21.5838 15.5262 21.671 15.6295C21.7581 15.7329 21.8059 15.864 21.8059 15.9996C21.8059 16.1351 21.7581 16.2662 21.671 16.3696C21.5838 16.473 21.463 16.5419 21.3301 16.5641H15.0872ZM22.6375 20.0013L23.1758 18.7794H25.2112C25.1822 18.6867 25.1371 18.6 25.0779 18.5233C25.0103 18.4386 24.9295 18.3655 24.8386 18.3068C24.7409 18.2436 24.6351 18.1938 24.5242 18.159C24.4055 18.1201 24.2815 18.1004 24.1567 18.1005H22.6375L23.1758 16.8803H28.9983L28.4583 18.1005H27.0535C27.1086 18.1468 27.1606 18.1967 27.209 18.2501C27.2562 18.3034 27.2985 18.3609 27.3354 18.4219C27.3696 18.4814 27.4004 18.5428 27.4277 18.6058C27.4506 18.6609 27.4666 18.7186 27.4756 18.7777H29L28.46 19.9996H27.3577C27.2719 20.2153 27.1499 20.4147 26.9971 20.589C26.8321 20.7779 26.6444 20.9453 26.4382 21.0874C26.2246 21.2365 25.9954 21.3615 25.7546 21.4604C25.5113 21.5584 25.2571 21.6265 24.9976 21.6632L28.0566 24.8305H25.6316L22.8972 21.823V20.6973H24.1038C24.2199 20.6976 24.3353 20.679 24.4456 20.6423C24.5562 20.6042 24.6613 20.5516 24.7583 20.4859C24.8546 20.4258 24.9411 20.351 25.0146 20.2642C25.0801 20.1861 25.1306 20.0963 25.1633 19.9996H22.6375V20.0013ZM20.5508 24.8666C20.6273 24.8624 20.704 24.8739 20.7759 24.9004C20.8479 24.9269 20.9138 24.968 20.9695 25.021C21.0252 25.074 21.0695 25.1378 21.0998 25.2086C21.1301 25.2795 21.1458 25.3558 21.1458 25.4329C21.1458 25.51 21.1301 25.5863 21.0998 25.6571C21.0695 25.7279 21.0252 25.7918 20.9695 25.8448C20.9138 25.8978 20.8479 25.9388 20.7759 25.9653C20.704 25.9919 20.6273 26.0034 20.5508 25.9991H9.31079C8.96329 25.9987 8.63014 25.8597 8.38442 25.6126C8.1387 25.3655 8.00045 25.0304 8 24.681V7.31815C8.00045 6.9687 8.1387 6.63368 8.38442 6.38658C8.63014 6.13948 8.96329 6.00045 9.31079 6H25.4146C25.7624 6 26.0959 6.13882 26.342 6.38597C26.5881 6.63313 26.7266 6.9684 26.7271 7.31815V13.8745C26.7271 14.025 26.6676 14.1692 26.5619 14.2756C26.4561 14.3819 26.3127 14.4417 26.1631 14.4417C26.0135 14.4417 25.8701 14.3819 25.7643 14.2756C25.6585 14.1692 25.5991 14.025 25.5991 13.8745V7.31815C25.5995 7.29401 25.5949 7.27005 25.5854 7.24785C25.576 7.22564 25.562 7.20567 25.5444 7.18926C25.5276 7.1716 25.5075 7.15748 25.4852 7.14775C25.4629 7.13801 25.4389 7.13284 25.4146 7.13255H9.31079C9.26212 7.1336 9.21567 7.15326 9.18091 7.18754C9.14711 7.22269 9.1276 7.26928 9.12622 7.31815V24.6758C9.12752 24.7246 9.14738 24.7711 9.18171 24.8056C9.21605 24.8402 9.26225 24.8601 9.31079 24.8614L20.5508 24.8666ZM15.082 20.7197C14.9486 20.6952 14.8279 20.6244 14.7411 20.5197C14.6542 20.415 14.6066 20.2829 14.6066 20.1465C14.6066 20.0101 14.6542 19.8781 14.7411 19.7733C14.8279 19.6686 14.9486 19.5978 15.082 19.5734H19.9954C20.1288 19.5978 20.2494 19.6686 20.3363 19.7733C20.4232 19.8781 20.4708 20.0101 20.4708 20.1465C20.4708 20.2829 20.4232 20.415 20.3363 20.5197C20.2494 20.6244 20.1288 20.6952 19.9954 20.7197H15.082ZM15.082 12.4172C14.9455 12.4045 14.8194 12.3382 14.7311 12.2327C14.6428 12.1272 14.5994 11.991 14.6104 11.8535C14.6035 11.7851 14.6104 11.716 14.6306 11.6502C14.6507 11.5845 14.6838 11.5235 14.7277 11.4708C14.7717 11.4182 14.8257 11.3748 14.8865 11.3435C14.9474 11.3121 15.0138 11.2932 15.082 11.2881H21.3301C21.4669 11.3012 21.5932 11.3678 21.6817 11.4735C21.7702 11.5792 21.8139 11.7157 21.8035 11.8535C21.8144 11.9912 21.7708 12.1277 21.6821 12.2333C21.5934 12.3388 21.4669 12.4049 21.3301 12.4172H15.082ZM12.3784 19.374C12.5099 19.374 12.6384 19.4132 12.7478 19.4867C12.8571 19.5601 12.9423 19.6645 12.9926 19.7867C13.0429 19.9089 13.0561 20.0433 13.0304 20.173C13.0048 20.3026 12.9415 20.4218 12.8485 20.5153C12.7555 20.6088 12.6371 20.6724 12.5081 20.6982C12.3792 20.724 12.2455 20.7108 12.124 20.6602C12.0025 20.6096 11.8987 20.5239 11.8257 20.4139C11.7526 20.304 11.7136 20.1748 11.7136 20.0425C11.7136 19.8652 11.7837 19.6952 11.9083 19.5698C12.033 19.4444 12.2021 19.374 12.3784 19.374ZM12.3784 15.2803C12.5104 15.28 12.6395 15.3191 12.7493 15.3926C12.8592 15.4661 12.9449 15.5708 12.9956 15.6933C13.0462 15.8158 13.0596 15.9508 13.0339 16.0809C13.0082 16.2111 12.9447 16.3307 12.8514 16.4245C12.7581 16.5184 12.6392 16.5822 12.5097 16.608C12.3803 16.6338 12.2461 16.6204 12.1243 16.5695C12.0024 16.5185 11.8983 16.4324 11.8252 16.3219C11.7521 16.2114 11.7133 16.0816 11.7136 15.9489C11.7141 15.7717 11.7843 15.6019 11.9088 15.4767C12.0334 15.3514 12.2022 15.2808 12.3784 15.2803ZM12.3784 11.1867C12.5103 11.1863 12.6393 11.2254 12.7492 11.2988C12.859 11.3722 12.9447 11.4768 12.9954 11.5992C13.0461 11.7217 13.0596 11.8565 13.034 11.9866C13.0085 12.1168 12.9452 12.2363 12.852 12.3303C12.7589 12.4242 12.6401 12.4882 12.5108 12.5142C12.3814 12.5402 12.2474 12.527 12.1255 12.4763C12.0036 12.4256 11.8994 12.3397 11.8261 12.2295C11.7528 12.1192 11.7136 11.9896 11.7136 11.8569C11.7136 11.6795 11.7836 11.5092 11.9082 11.3836C12.0329 11.258 12.2019 11.1871 12.3784 11.1867Z"
                                        fill="url(#paint0_linear_1254_48)" />
                                    <defs>
                                        <linearGradient id="paint0_linear_1254_48" x1="18.5" y1="6" x2="18.5" y2="26"
                                            gradientUnits="userSpaceOnUse">
                                            <stop stop-color="#262262" />
                                            <stop offset="1" stop-color="#4E45C8" />
                                        </linearGradient>
                                    </defs>
                                </svg>
                            </div>
                            <div class="right">
                                <div>
                                    <p class="count-number mb-0"><strong>10,000</strong></p>
                                    <span class="sub-text">Total Expenses</span>
                                </div>
                            </div>
                        </div>
                        <div class="custom-progress-low">
                            <small class="text-success-low">
                                <svg width="8" height="9" viewBox="0 0 8 9" fill="none"
                                    xmlns="http://www.w3.org/2000/svg">
                                    <path d="M4 8V1V8ZM4 8L1 5L4 8ZM4 8L7 5L4 8Z" fill="#EB7383" />
                                    <path d="M4 8V1M4 8L1 5M4 8L7 5" stroke="#EB7383" stroke-width="2"
                                        stroke-linecap="round" stroke-linejoin="round" />
                                </svg>
                                <span class="low-percentage ml-2">4.42%</span></small>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-md-6 mt-4">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="card shadow-sm">
                                <div class="card-body">
                                    <div class="container" id="dataChart">
                                              <div class="outer-line text-center" id="message-container">         
													<svg width="130" height="150" viewBox="0 0 95 91" fill="none" xmlns="http://www.w3.org/2000/svg">
													<g opacity="0.5" clip-path="url(#clip0_1879_256)">
													<path d="M46.4256 52.8242L13.9317 35.7748L4.79348 46.6932C16.3206 52.7779 27.8477 58.8626 39.3825 64.955L46.4256 52.8242ZM48.9382 18.123L16.3283 34.2768L48.1187 50.9633L79.9709 34.2459L61.7023 24.7019L48.9382 18.123ZM12.2849 33.937L0.3017 22.6016C-0.138974 22.0997 -0.0925875 21.3275 0.417666 20.8796C0.487247 20.8179 0.572289 20.7638 0.6496 20.7175L37.0709 0.139206C37.6507 -0.169662 38.3697 0.0465454 38.6944 0.610228L48.9227 14.6791L55.7416 1.92291C56.0585 1.32834 56.793 1.09669 57.3883 1.41328L94.343 20.926C94.4513 20.9877 94.5518 21.0572 94.6446 21.1499C95.1162 21.6286 95.1084 22.4008 94.6291 22.8718L83.6818 33.6127L94.2812 46.284C94.7141 46.8013 94.6446 47.5735 94.1266 47.9982C94.0493 48.0599 93.9642 48.114 93.8792 48.1603L84.3622 53.1871V72.028C84.3622 72.5377 84.0529 72.9701 83.6045 73.1554L49.1933 90.5987C48.9691 90.8458 48.6444 91.0002 48.2888 91.0002C47.8094 91.0002 47.3997 90.73 47.1987 90.3284L12.7256 73.1091C12.3004 72.8929 12.053 72.4682 12.053 72.0203V53.2798L2.35818 48.1603C2.27314 48.114 2.18809 48.0599 2.11078 47.9982C1.5928 47.5658 1.52322 46.7936 1.95616 46.284L12.2849 33.937ZM47.0363 16.2621L37.1946 2.83407L3.14675 22.1614L14.2718 32.5085L47.0363 16.2621ZM50.8323 16.2775L62.2357 22.2387L81.6254 32.2228L91.7299 22.3081L57.3264 4.13131L50.8323 16.2775ZM82.3134 35.7748L49.8195 52.8242L56.8626 64.9473L91.4516 46.6855L82.3134 35.7748Z" fill="#4D4D4D"></path>
													</g>
													<defs>
													<clipPath id="clip0_1879_256">
													<rect width="95" height="91" fill="white"></rect>
													</clipPath>
													</defs>
													</svg>    
													<p class="category-main-heading mb-0">Nothing!!</p>
													    <span>Your category is empty</span>
                                                </div>
                                        <div class="row" id="chart-row-body">
                                            <div class="col-md-6">
                                                <div id="chart-container">
                                                    <canvas id="projectCategoryChart" width="431" height="413"
                                                        style="display: block; box-sizing: border-box; height: 230px; width: 240px;"></canvas>
                                                    <div class="center-text">Category<br>Percentage</div>
                                                </div>
                                            </div>
                                            <div class="col-md-6 mt-5">
                                                <div class="chart-heading">
                                                    <h3>Project Category</h3>
                                                </div>
                                                <!-- <div class="legend-container">
                                                    <ul>
                                                        <li><span style="background-color: #F6F6F6;"></span>Residential
                                                        </li>
                                                        <li><span style="background-color: #FFAE4C;"></span>Premium</li>
                                                        <li><span style="background-color: #262262;"></span>Commercial
                                                        </li>
                                                    </ul>
                                                    <ul>
                                                        <li><span style="background-color: #BD1BBA;"></span>Retail</li>
                                                        <li><span style="background-color: #4C76FF;"></span>Town Ship
                                                        </li>
                                                        <li><span style="background-color: #73BD1B;"></span>Luxury</li>
                                                    </ul>
                                                </div> -->
                                                
                                                <div class="legend-container"></div>
                                                
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-12">
                            <div class="analytics-container shadow-sm">
                                <h3 class="main-heading text-center">Sales Analytics</h3>
                                <canvas id="salesChart"></canvas>
                                <div class="summary-box">
                                    <div class="row">
                                        <div class="col-md-6">
                                            <p class="bottom-box-heading mb-0">Income</p>
                                            <span>
                                                <svg xmlns="http://www.w3.org/2000/svg" width="13" height="13" fill="currentColor" class="bi bi-currency-rupee" viewBox="0 0 16 16">
                                                    <path d="M4 3.06h2.726c1.22 0 2.12.575 2.325 1.724H4v1.051h5.051C8.855 7.001 8 7.558 6.788 7.558H4v1.317L8.437 14h2.11L6.095 8.884h.855c2.316-.018 3.465-1.476 3.688-3.049H12V4.784h-1.345c-.08-.778-.357-1.335-.793-1.732H12V2H4z"></path>
                                                </svg>
                                            </span>
                                            <span class="total-value">100000</span>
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
                                            <span>
                                                <svg xmlns="http://www.w3.org/2000/svg" width="13" height="13" fill="currentColor" class="bi bi-currency-rupee" viewBox="0 0 16 16">
                                                    <path d="M4 3.06h2.726c1.22 0 2.12.575 2.325 1.724H4v1.051h5.051C8.855 7.001 8 7.558 6.788 7.558H4v1.317L8.437 14h2.11L6.095 8.884h.855c2.316-.018 3.465-1.476 3.688-3.049H12V4.784h-1.345c-.08-.778-.357-1.335-.793-1.732H12V2H4z"></path>
                                                </svg>
                                            </span>
                                            <span class="total-value">500000</span>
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
                                </div>
                            </div>
                        </div>
                    </div>
                </div>                
                <div class="col-md-6 mt-4">
                    <div class="ticket-container">
                        <div class="header">
                            <p class="mb-0"><strong>Recent Tickets</strong></p>
                        </div>
                            <div class="ticket-body"></div>
                    </div>
                </div>
                
            </div>
        </div>
    </div>
</section> 
<script>

    // Pie Chart Data
/*         var ctx = document.getElementById('projectCategoryChart').getContext('2d');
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
            hoverOffset: 22
        }]
    };
*/
    // Chart Configuration
    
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
            hoverOffset: 22
        }]
    };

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
    
    
</script>
