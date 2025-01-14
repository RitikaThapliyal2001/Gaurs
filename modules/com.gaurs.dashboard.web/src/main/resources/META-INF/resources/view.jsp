
    <link href="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.8/index.global.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css">
    <style>
        body {
            font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, 'Open Sans', 'Helvetica Neue', sans-serif;
            background-color: #f9f9f9;
            margin: 0;
            padding: 0;
        }
        .dash-outer-space{
            display: flex;

        }

        .app-container .left-side-bar {
            width: 250px;
            padding: 20px;
            border-right: 1px solid #ccc;
            background-color: #fff;
            height: 100%;
        }

        .app-container .left-side-bar .sidebar-section {
            margin-bottom: 20px;
        }

        .app-container .left-side-bar .sidebar-section h2 {
            display: flex;
            align-items: center;
            font-size: 16px;
            font-weight: 600;
            margin: 0;
            margin-bottom: 10px;
            border-left: 2px solid #000000;
            padding: 10px;
        }

        .app-container .left-side-bar .sidebar-section h2 img {
            width: 25px;
            height: 25px;
            margin-right: 8px;
        }

        .app-container .left-side-bar ul {
            list-style: none;
            padding: 0;
            margin: 0;
            position: relative;
        }

        .app-container .left-side-bar ul::before {
            content: '';
            position: absolute;
            left: 8px;
            top: 0;
            bottom: 0;
            width: 1px;
            background-color: #ccc;
        }

        .app-container .left-side-bar ul li {
            font-size: 16px;
            color: #333;
            padding-left: 25px;
            position: relative;
            margin-bottom: 8px;
        }
        .app-container .left-side-bar ul li a{
          color: inherit;
          text-decoration: none;

         
        }

        .app-container .left-side-bar ul li::before {
            content: '';
            position: absolute;
            left: 8px;
            top: 50%;
            width: 15px;
            height: 1px;
            background-color: #ccc;
            transform: translateY(-50%);
        }

        .app-container .left-side-bar ul li:last-child {
            margin-bottom: 0;
        }

        .app-container .left-side-bar ul li:hover {
            color: #000;
        }
        .outer-main{
            width: 100%;
            background: #f9f9f9;
        }

        .gaur-dashboard-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px;
            background-color: #F2F2F2;
            border-bottom: 1px solid #ddd;
        }

        .inside-head h4 {
            color: #000000;
            font-size: 14px;
            font-weight: 500;
            line-height: 16.8px;
            text-align: left;
        }

        .inside-head p {
            font-size: 32px;
            font-weight: 800;
            line-height: 38.4px;
            text-align: left;
            color: #73BD1B;
            margin-bottom: 0px;
        }

        .gaur-dashboard-header .head-btn-here {
            display: flex;
            gap: 20px;
        }

        .gaur-dashboard-header .head-btn-here .create-btn,
        .gaur-dashboard-header .head-btn-here .month-btn {
            border: 1px solid #0000001F;
            border-radius: 8px;
            color: #000000;
            font-size: 14px;
            font-weight: 500;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 10px;
        }

        .gaur-dashboard-header .head-btn-here .create-btn {
            gap: 5px;
            width: 106px;
        }

        .gaur-dashboard-header .head-btn-here .month-btn {
            gap: 10px;
            width: 156px;
        }

        .gaur-dashboard-tabs {
            background-color: #FFFFFF;
            padding: 20px;
            margin-top: 30px;
        }

        .gaur-dashboard-tabs .nav {
            display: flex;
            justify-content: space-between;
            border-bottom: none;
        }

        .gaur-dashboard-tabs .nav-link {
            color: #000000;
            font-size: 14px;
            font-weight: 500;
            border: none;
            background:none;
        }

        .gaur-dashboard-tabs .nav-link.active {
            font-weight: 700;
            border: 1px solid #262262;
            border-radius: 8px;
            background-color: #FFFFFF;
        }

        .dashboard-boxes {
            display: flex;
            justify-content: space-between;
            margin-top: 25px;
        }

        .dashboard-box {
            position: relative;
            padding: 25px;
            background-color: #fff;
            max-width: 389px;
            width: 100%;
        }

        .dashboard-box-head {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }

        .dashboard-total-projects {
            background-image: url(/documents/d/guest/bgggg);
            background-position: bottom right;
            background-repeat: no-repeat;
        }

        .dashboard-boxes .icon-image {
            width: 32px;
            height: 32px;
        }

        .dashboard-boxes .box-head {
            display: flex;
            justify-content: space-between;
        }

        .box-head p {
            color: #000000;
            font-size: 14px;
            font-weight: 500;
            line-height: normal;
        }

        .box-content h2 {
            color: #262262;
            font-size: 32px;
            font-weight: 800;
            line-height: normal;

        }

        .box-content p {
            font-size: 14px;
            font-weight: 500;
            line-height: normal;
            color: #000000;
            max-width: 115px;
        }

        .chart-calendar-space {
            display: flex;
            justify-content: space-between;
            gap: 20px;
            border-radius: 8px;
            margin-top: 20px;
        }

        .chart-section {
            flex: 3;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 8px;
            background-color: #fff;
        }

        .calendar-section {
            flex: 1;
            padding: 0px;
            border-radius: 8px;
            background-color: #fff;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .calendar-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            width: 100%;
            margin-bottom: 10px;
            padding:20px;
        }

        .calendar-header h2 {
            margin: 0;
            font-size: 16px;
            color: #333;
        }

        .calendar-header a {
            font-size: 14px;
            color: #000000;
            text-decoration: none;
        }

        .calendar-header a:hover {
            text-decoration: underline;
        }

        #calendar {
            font-size: 14px;
            color: #444;
        }

        .fc-toolbar-title {
            font-size: 14px;
            font-weight: bold;
            color: #333;
        }

        .fc-button {
            font-size: 12px;
            background-color: #f0f0f0;
            border: none;
            border-radius: 4px;
            color: #333;
            padding: 5px 10px;
            margin: 2px;
        }

        .fc-button:hover {
            background-color: #007bff;
            color: #fff;
        }

        .fc-daygrid-day {
            font-size: 11px;
            color: #666;
        }

        .fc .fc-daygrid-day-top {
            display: flex;
            justify-content: center;
        }

        .fc-daygrid-day-events {
            font-size: 10px;
            color: #007bff;
        }

        .fc-day-today {
            background-color: rgba(0, 123, 255, 0.1);
        }

        .fc-daygrid-event {
            background-color: #007bff;
            color: #fff;
            border-radius: 3px;
            padding: 2px 4px;
            font-size: 10px;
        }

        .fc .fc-daygrid-day-number {
            color: #000000;
            font-size: 14px;
            font-weight: 500;
            line-height: normal;
            text-decoration: none;


        }

        .fc .fc-scroller-liquid-absolute {
            position: inherit;
        }

        .fc .fc-col-header-cell-cushion {
            color: #000000;
            font-size: 14px;
            font-weight: 700;
            line-height: normal;
            text-decoration: none;

        }

        /* Modal Scoped Styling */
        .project-request-modal .modal-content {
            border-radius: 8px;
            border: none;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }

        .project-request-modal .modal-header {
            border-bottom: none;
            text-align: center;
            display: block;
            position: relative;
        }
        .project-request-modal .modal-header .btn-close{
         position: absolute;
		    top: 20px;
		    right: 20px;
        }

        .project-request-modal .modal-title {
            font-weight: 600;
            font-size: 16px;
        }

        .project-request-modal .modal-title img {
            height: 42px;
        }

        .project-request-modal .modal-body {
            padding: 2rem;
            border: none;
            
        }
        

        .project-request-modal form label {
            font-weight: 500;
            margin-bottom: 0.5rem;
            display: block;
        }

        .project-request-modal input,
        .project-request-modal textarea,
        .project-request-modal select {
            border-radius: 6px;
            border: 1px solid #ccc;
            padding: 10px;
            font-size: 1rem;
            margin-bottom: 1.5rem;
            width: 100%;
        }

        .project-request-modal .input-group {
            margin-bottom: 1.5rem;
        }

        .project-request-modal .upload-box {
            border: 2px dashed #ccc;
            text-align: center;
            padding: 30px;
            border-radius: 8px;
            background-color: #fafafa;
            color: #777;
        }

        .project-request-modal .upload-box i {
            font-size: 24px;
            margin-bottom: 10px;
            display: block;
            color: #888;
        }

        .project-request-modal .btn {
            border-radius: 6px;
            padding: 10px 20px;
        }

        .project-request-modal .btn-success {
            background-color: #4CAF50;
            border: none;
        }

        .project-request-modal .btn-light {
            background-color: #f5f5f5;
            color: #555;
            border: none;
        }

        .project-request-modal .footer-buttons {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .project-request-modal .btn.disabled {
            opacity: 0.6;
        }
		
		canvas {
		    width: 100% !important;
		    height: 100% !important;
		}
				

        @media (max-width: 768px) {
            .gaur-dashboard-header {
                flex-direction: column;
                align-items: flex-start;
            }

            .gaur-dashboard-header .head-btn-here {
                flex-direction: column;
                gap: 10px;
            }

            .gaur-dashboard-tabs .nav {
                flex-wrap: wrap;
                gap: 10px;
            }
        }
    </style>
    <div class="dash-outer-space">
        <div class="app-container">
            <div class="left-side-bar">
                <div class="sidebar-section">
                    <h2>
                        <img src="/documents/d/guest/tick-2_svgrepo-com" alt="Active Projects Icon">
                        Active Projects
                    </h2>
                    <ul>
                        <li><a href="/project-dashboard">Passport Studios</a></li>
                        <li><a href="/project-dashboard">Gaur Aero Heights</a></li>
                        <li><a href="/project-dashboard">Trecento Residences</a></li>
                        <li><a href="/project-dashboard">Gaur City</a></li>
                    </ul>
                </div>
                <div class="sidebar-section">
                    <h2>
                        <img src="/documents/d/guest/archive_svgrepo-com" alt="Archived Projects Icon">
                        Archived Projects
                    </h2>
                    <ul>
                        <li><a href="/project-dashboard">Gaur Global Village</a></li>
                        <li><a href="/project-dashboard">16th Parkview </a></li>
                        <li><a href="/project-dashboard">Gaur Valerio</a></li>
                        <li><a href="/project-dashboard">Gaur Saundaryam</a></li>
                    </ul>
                </div>
            </div>
        </div>
        <div class="outer-main">
            <div class="gaur-dashboard-header">
                <div class="inside-head">
                    <h4>Hello User</h4>
                    <p>Good Morning</p>
                </div>
                <div class="head-btn-here">
                    <button class="create-btn" id="openModalBtn">
                    Create <span><img src="/documents/d/guest/plus-circle" alt="plus-circle"></span>
                </button>
                <button class="month-btn">
                    <span><img src="/documents/d/guest/calendar-days_svgrepo-com" alt="calendar-days"></span>
                    This Month <span><img src="/documents/d/guest/arrow-1" alt="arrow"></span>
                </button>
                </div>
            </div>

            <div class="gaur-dashboard-tabs">
                <ul class="nav nav-tabs" id="dashboardTabs" role="tablist">
                    <li class="nav-item" role="presentation">
                        <button class="nav-link active" id="design-tab" data-bs-toggle="tab" data-bs-target="#design"
                            type="button" role="tab">Design</button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="planning-tab" data-bs-toggle="tab" data-bs-target="#planning"
                            type="button" role="tab">Planning</button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="architecture-tab" data-bs-toggle="tab"
                            data-bs-target="#architecture" type="button" role="tab">Architecture</button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="procurement-tab" data-bs-toggle="tab" data-bs-target="#procurement"
                            type="button" role="tab">Procurement</button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="execution-tab" data-bs-toggle="tab" data-bs-target="#execution"
                            type="button" role="tab">Execution</button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="delivery-tab" data-bs-toggle="tab" data-bs-target="#delivery"
                            type="button" role="tab">Delivery</button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="maintenance-tab" data-bs-toggle="tab" data-bs-target="#maintenance"
                            type="button" role="tab">Maintenance</button>
                    </li>
                </ul>
            </div>

            <div class="tab-content">
                <div class="tab-pane fade show active" id="design" role="tabpanel">
                    <div class="dashboard-boxes">
                        <div class="dashboard-box dashboard-total-projects">
                            <div class="box-head">
                                <p>Total Projects</p>
                                <div class="icon-image"><img src="/documents/d/guest/sett" alt="project-icon"></div>
                            </div>
                            <div class="box-content">
                                <h2>120+</h2>
                                <p>5 more to break last month record</p>
                            </div>
                        </div>
                        <div class="dashboard-box dashboard-deadline">
                            <div class="box-head">
                                <p>Projects Near Deadline</p>
                                <div class="icon-image"><img src="/documents/d/guest/project-20px-fill-arrow_svgrepo-com" alt="project-icon"></div>
                            </div>
                            <div class="box-content">
                                <h2>5 Projects</h2>
                                <p>Due This Week</p>
                            </div>
                        </div>
                        <div class="dashboard-box dashboard-distribution">
                            <div class="box-head">
                                <p>Stage-wise Project Distribution</p>
                                <div class="icon-image"><img src="/documents/d/guest/sett" alt="project-icon"></div>
                            </div>
                            <div class="box-content">
                                <p><strong>Design:</strong> 3</p>
                                <p><strong>Execution:</strong> 8</p>
                                <p><strong>Delivery:</strong> 2</p>
                            </div>
                        </div>
                        <div class="dashboard-box dashboard-tasks">
                            <div class="box-head">
                                <p>Pending Tasks</p>
                                <div class="icon-image"><img src="/documents/d/guest/project-20px-fill-arrow_svgrepo-com" alt="project-icon"></div>
                            </div>
                            <div class="box-content">
                                <h2>23</h2>
                                <p>Pending Tasks</p>
                            </div>
                        </div>
                    </div>
                    <div class="chart-calendar-space">
                        <!-- Chart -->
                        <div class="chart-section">
                            <canvas id="chart"></canvas>
                        </div>

                        <!-- Calendar -->
                        <div class="calendar-section">
                            <div class="calendar-header">
                                <h2>Calendar</h2>
                                <a href="#">View More</a>
                            </div>
                            <div id="calendar"></div>
                        </div>
                    </div>
                </div>
                <div class="tab-pane fade" id="planning" role="tabpanel">
                    <p>Dummy content for Planning tab.</p>
                </div>
                <div class="tab-pane fade" id="architecture" role="tabpanel">
                    <p>Dummy content for Architecture tab.</p>
                </div>
                <div class="tab-pane fade" id="procurement" role="tabpanel">
                    <p>Dummy content for Procurement tab.</p>
                </div>
                <div class="tab-pane fade" id="execution" role="tabpanel">
                    <p>Dummy content for Execution tab.</p>
                </div>
                <div class="tab-pane fade" id="delivery" role="tabpanel">
                    <p>Dummy content for Delivery tab.</p>
                </div>
                <div class="tab-pane fade" id="maintenance" role="tabpanel">
                    <p>Dummy content for Maintenance tab.</p>
                </div>
            </div>
                <div class="tab-pane fade" id="planning" role="tabpanel">
                    <p>Dummy content for Planning tab.</p>
                </div>
                <div class="tab-pane fade" id="architecture" role="tabpanel">
                    <p>Dummy content for Architecture tab.</p>
                </div>
                <div class="tab-pane fade" id="procurement" role="tabpanel">
                    <p>Dummy content for Procurement tab.</p>
                </div>
                <div class="tab-pane fade" id="execution" role="tabpanel">
                    <p>Dummy content for Execution tab.</p>
                </div>
                <div class="tab-pane fade" id="delivery" role="tabpanel">
                    <p>Dummy content for Delivery tab.</p>
                </div>
                <div class="tab-pane fade" id="maintenance" role="tabpanel">
                    <p>Dummy content for Maintenance tab.</p>
                </div>
            </div>
        </div>
    </div>
    <div class="modal fade project-request-modal" id="projectRequestModal" tabindex="-1"
        aria-labelledby="projectRequestLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title text-center" id="projectRequestLabel">
                        <img src="/documents/d/guest/gaurs-logo" alt="GAURS Logo"><br>
                        Project Request Form
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <form>
                        <!-- Project Owner -->
                        <div class="row">
                            <div class="col-md-6">
                                <label>Project Owner</label>
                                <input type="text" placeholder="First Name">
                            </div>
                            <div class="col-md-6">
                                <label>&nbsp;</label>
                                <input type="text" placeholder="Last Name">
                            </div>
                        </div>
                        <!-- Project Date -->
                        <div class="row">
                            <div class="col-md-4">
                                <label>Project Date</label>
                                <select>
                                    <option>Month</option>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label>&nbsp;</label>
                                <select>
                                    <option>Day</option>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label>&nbsp;</label>
                                <select>
                                    <option>Year</option>
                                </select>
                            </div>
                        </div>
                        <!-- Project Title -->
                        <div class="row">
                            <div class="col-12">
                                <label>Project Title</label>
                                <input type="text" placeholder="Project Title">
                            </div>
                        </div>
                        <!-- Description -->
                        <div class="row">
                            <div class="col-12">
                                <label>Description</label>
                                <textarea rows="4" placeholder="Type Something Here...."></textarea>
                            </div>
                        </div>
                        <!-- Upload File -->
                        <div class="row">
                            <div class="col-12">
                                <label>Upload File</label>
                                <div class="upload-box">
                                    <i class="bi bi-upload"></i>
                                    <span>Browse Files</span><br>
                                    <small>Drag and drop files here</small>
                                </div>
                            </div>
                        </div>
                        <!-- Buttons -->
                        <div class="footer-buttons mt-4">
                            <button type="reset" class="btn btn-light">Reset Form</button>
                            <div>
                                <button type="button" class="btn btn-success">Submit</button>
                                <button type="button" class="btn btn-light disabled">Save as Draft</button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.8/index.global.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
        // Chart.js
        const ctx = document.getElementById('chart').getContext('2d');
        const chart = new Chart(ctx, {
            type: 'line',
            data: {
                labels: ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'],
                datasets: [
                    {
                        label: 'Expenses',
                        data: [20, 40, 60, 80, 100, 60, 40, 70, 90, 110, 70, 50],
                        borderColor: 'blue',
                        backgroundColor: 'rgba(0, 0, 255, 0.1)',
                        fill: true,
                        tension: 0.4,
                        pointRadius: 4,
                    },
                    {
                        label: 'Income',
                        data: [50, 70, 40, 90, 120, 80, 60, 100, 110, 130, 100, 90],
                        borderColor: 'green',
                        backgroundColor: 'rgba(0, 255, 0, 0.1)',
                        fill: true,
                        tension: 0.4,
                        pointRadius: 4,
                    },
                ],
            },
            options: {
                responsive: true,
                plugins: {
                    legend: {
                        display: true,
                        position: 'top',
                    },
                },
                scales: {
                    x: {
                        grid: {
                            display: false,
                        },
                    },
                    y: {
                        beginAtZero: true,
                        grid: {
                            display: true,
                        },
                    },
                },
            },
        });

        // FullCalendar
        document.addEventListener('DOMContentLoaded', function () {
            const calendarEl = document.getElementById('calendar');
            const calendar = new FullCalendar.Calendar(calendarEl, {
                initialView: 'dayGridMonth',
                headerToolbar: {
                    left: 'prev,next today',
                    center: 'title',
                    right: '',
                },
                events: [
                    {
                        title: 'Event 1',
                        start: '2024-11-10',
                    },
                    {
                        title: 'Event 2',
                        start: '2024-11-14',
                    },
                    {
                        title: 'Event 3',
                        start: '2024-11-21',
                    },
                ],
            });
            calendar.render();
        });
        $(document).ready(function () {
            $('#openModalBtn').click(function () {
                $('#projectRequestModal').modal('show');
            });
        });
    </script>
