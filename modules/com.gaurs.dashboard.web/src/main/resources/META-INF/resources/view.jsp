<%@ include file="/init.jsp" %>
    <link href="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.8/index.global.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.css">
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
        
    /* Admin Dashboard Specific Styles */
.admin-dashboard {
  display: flex;
  min-height: 100vh;
  background-color: #f4f7fa;
}

/* Sidebar Styles */
.admin-sidebar {
  width: 250px;
  background-color: #2c3e50;
  color: #fff;
  padding: 20px 0;
  box-shadow: 2px 0 5px rgba(0, 0, 0, 0.1);
}

.admin-sidebar ul {
  list-style: none;
  padding: 0;
  margin: 0;
}

.admin-sidebar ul li {
  margin: 0;
}

.admin-sidebar ul li a {
  color: #fff;
  text-decoration: none;
  font-size: 14px;
  display: flex;
  align-items: center;
  padding: 12px 20px;
  transition: background-color 0.3s, padding-left 0.3s;
}

.admin-sidebar ul li a:hover,
.admin-sidebar ul li a.active {
  background-color: #34495e;
  padding-left: 25px;
}

.admin-sidebar ul li a i {
  width: 24px;
  text-align: center;
  margin-right: 10px;
  font-size: 16px;
}

.admin-sidebar ul li a span {
  flex: 1;
}

/* Main Content Styles */
.admin-main-content {
  flex: 1;
  padding : 20px;
  background-color: #fff;
  box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

.admin-tab-content {
  display: none;
}

.admin-tab-content.active {
  display: block;
}

.admin-tab-content h2 {
  margin-top: 0;
  color: #2c3e50;
  font-size: 24px;
}

.admin-tab-content p {
  color: #555;
  font-size: 14px;
}
/* Project Categories Tab Styles */
#project-categories {
  padding: 20px;
}

.pc-add-btn {
  background-color: #2c3e50;
  color: white;
  border: none;
  padding: 10px 20px;
  border-radius: 5px;
  cursor: pointer;
  margin-bottom: 20px;
}

.pc-add-btn:hover {
  background-color: #45a049;
}

.pc-table {
  width: 100%;
  border-collapse: collapse;
  margin-top: 10px;
}

.pc-table th, .pc-table td {
  padding: 12px;
  text-align: left;
  border-bottom: 1px solid #ddd;
}

.pc-table th {
  background-color: #f4f4f4;
  font-weight: bold;
}

.pc-table tr:hover {
  background-color: #f9f9f9;
}

.pc-status-select {
  padding: 5px;
  border-radius: 5px;
  border: 1px solid #ddd;
}

.pc-edit-btn, .pc-delete-btn {
  padding: 5px 10px;
  border: none;
  border-radius: 5px;
  cursor: pointer;
  margin-right: 5px;
}

.pc-edit-btn {
  background-color: #2c3e50;
  color: white;
}

.pc-edit-btn:hover {
  background-color: #1e88e5;
}

.pc-delete-btn {
  background-color: #f44336;
  color: white;
}

.pc-delete-btn:hover {
  background-color: #e53935;
}

/* DataTables Custom Styling */
.dataTables_wrapper {
  margin-top: 20px;
}

.dataTables_filter input {
  padding: 5px;
  border: 1px solid #ddd;
  border-radius: 5px;
}

.dataTables_length select {
  padding: 5px;
  border: 1px solid #ddd;
  border-radius: 5px;
}

.dataTables_paginate .paginate_button {
  padding: 5px 10px;
  border: 1px solid #ddd;
  border-radius: 5px;
  margin-left: 5px;
  cursor: pointer;
}

.dataTables_paginate .paginate_button:hover {
  background-color: #f4f4f4;
}
/* General Styles */
.admin-tab-content {
  padding: 30px;
  background-color: #ffffff;
  border-radius: 12px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
  margin: 0 auto;
}

.admin-tab-content h2 {
  color: #2c3e50;
  font-size: 28px;
  margin-bottom: 10px;
}

.admin-tab-content p {
  color: #666;
  font-size: 16px;
  margin-bottom: 20px;
}

.project-creation-form {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.form-row {
  display: flex;
  gap: 20px;
}

.form-group {
  flex: 1;
  display: flex;
  flex-direction: column;
}

.form-group.full-width {
  flex: 0 0 100%;
}

.form-group label {
  font-size: 14px;
  font-weight: 600;
  color: #2c3e50;
  margin-bottom: 8px;
}

.form-control {
  width: 100%;
  border: 1px solid #ddd;
  border-radius: 8px;
  font-size: 14px;
  color: #2c3e50;
  background-color: #f9f9f9;
  transition: border-color 0.3s ease, box-shadow 0.3s ease;
}

.form-control:focus {
  border-color: #2c3e50;
  outline: none;
  box-shadow: 0 0 0 3px rgba(44, 62, 80, 0.1);
}

textarea.form-control {
  resize: vertical;
  min-height: 100px;
}

select.form-control {
  appearance: none;
  background-image: url('data:image/svg+xml;utf8,<svg fill="%232c3e50" height="24" viewBox="0 0 24 24" width="24" xmlns="http://www.w3.org/2000/svg"><path d="M7 10l5 5 5-5z"/></svg>');
  background-repeat: no-repeat;
  background-position: right 12px center;
  background-size: 12px;
}

.btn-create-project {
  padding: 12px 24px;
  font-size: 16px;
  font-weight: 600;
  color: #fff;
  background-color: #2c3e50;
  border: none;
  border-radius: 8px;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

.btn-create-project:hover {
  background-color: #1a252f;
}

/* File Upload Customization */
input[type="file"].form-control {
  padding: 10px;
  background-color: #f9f9f9;
  cursor: pointer;
}

/* Responsive Design */
@media (max-width: 768px) {
  .form-row {
    flex-direction: column;
    gap: 15px;
  }
}
    </style>
    <%if(checkAdmin){%>
    	
    	 <!-- ---------------------------------------------- Admin Dashboard -------------------------------------- -->
     <div class="admin-dashboard">
    <!-- Sidebar -->
    <div class="admin-sidebar">
      <ul>
        <li>
          <a href="#dashboard" class="admin-tab active">
            <i class="fas fa-tachometer-alt"></i>
            <span>Dashboard</span>
          </a>
        </li>
        <li>
          <a href="#project-categories" class="admin-tab">
            <i class="fas fa-folder"></i>
            <span>Project Categories</span>
          </a>
        </li>
        <li>
          <a href="#project-creation" class="admin-tab">
            <i class="fas fa-plus-circle"></i>
            <span>Project Creation</span>
          </a>
        </li>
        <li>
          <a href="#document-structure" class="admin-tab">
            <i class="fas fa-file-alt"></i>
            <span>Document Structure</span>
          </a>
        </li>
        <li>
          <a href="#user-management" class="admin-tab">
            <i class="fas fa-users"></i>
            <span>User Management</span>
          </a>
        </li>
        <li>
          <a href="#projects" class="admin-tab">
            <i class="fas fa-project-diagram"></i>
            <span>Projects</span>
          </a>
        </li>
      </ul>
    </div>

    <!-- Main Content -->
    <div class="admin-main-content">
      <div id="dashboard" class="admin-tab-content active">
        <h2>Dashboard</h2>
        <p>Welcome to the Dashboard! Here you can view an overview of your system.</p>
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
      
      <div id="project-categories" class="admin-tab-content">
  <h2>Project Categories</h2>
  <p>Manage your project categories here.</p>
  
  <!-- Add Button -->
  <button id="add-category-btn" class="pc-add-btn">Add Category</button>
  
  <!-- Data Table -->
  <table id="project-categories-table" class="pc-table display">
  <thead>
    <tr>
      <th>S.No</th>
      <th>Categories</th>
      <th>Description</th>
      <th>Status</th>
      <th>Actions</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>1</td>
      <td>Commercial</td>
      <td>Real estate projects</td>
      <td>
        <select class="pc-status-select">
          <option value="active">Active</option>
          <option value="inactive">Inactive</option>
        </select>
      </td>
      <td>
        <button class="pc-edit-btn">Edit</button>
        <button class="pc-delete-btn">Delete</button>
      </td>
    </tr>
    <tr>
      <td>2</td>
      <td>Premium</td>
      <td>High-end residential projects</td>
      <td>
        <select class="pc-status-select">
          <option value="active">Active</option>
          <option value="inactive">Inactive</option>
        </select>
      </td>
      <td>
        <button class="pc-edit-btn">Edit</button>
        <button class="pc-delete-btn">Delete</button>
      </td>
    </tr>
  </tbody>
</table>

</div>
      <div id="project-creation" class="admin-tab-content">
  <h2>Project Creation</h2>
  <p>Create new projects and manage existing ones.</p>
  <form class="project-creation-form">
    <!-- Row 1: Project Name and Project Category -->
    <div class="form-row">
      <div class="form-group">
        <label for="project-name">Project Name</label>
        <input type="text" id="project-name" name="project-name" class="form-control" placeholder="Enter project name" required>
      </div>
      <div class="form-group">
  <label for="project-category">Project Category</label>
  <select id="project-category" name="project-category" class="form-control" required>
    <option value="">Select a category</option>
    <option value="premium">Premium</option>
    <option value="commercial">Commercial</option>
    <option value="residential">Residential</option>
    <option value="retail">Retail</option>
    <option value="township">Township</option>
    <option value="luxury">Luxury</option>
  </select>
</div>

    </div>

    <!-- Row 2: Description and Folder Structure -->
    <div class="form-row">
      <div class="form-group">
        <label for="project-description">Description</label>
        <textarea id="project-description" name="project-description" class="form-control" rows="4" placeholder="Enter project description" required></textarea>
      </div>
      <div class="form-group">
        <label for="folder-structure">Folder Structure</label>
        <select id="folder-structure" name="folder-structure" class="form-control" required>
          <option value="">Select a folder structure</option>
          <option value="basic">Basic</option>
          <option value="advanced">Advanced</option>
          <option value="custom">Custom</option>
        </select>
      </div>
    </div>

    <!-- Row 3: File Upload -->
    <div class="form-row">
      <div class="form-group full-width">
        <label for="file-upload">File Upload</label>
        <input type="file" id="file-upload" name="file-upload" class="form-control" required>
      </div>
    </div>

    <!-- Submit Button -->
    <div class="form-row">
      <button type="submit" class="btn-create-project">Create Project</button>
    </div>
  </form>
</div>
      <div id="document-structure" class="admin-tab-content">
        <h2>Document Structure</h2>
        <p>Organize and manage your document structure.</p>
        <liferay-portlet:runtime portletName="com_liferay_document_library_web_portlet_DLAdminPortlet" queryString="p_p_state=maximized"/>
        
      </div>
      <div id="user-management" class="admin-tab-content">
        <h2>User Management</h2>
        <p>Manage users and their permissions.</p>
      </div>
      <div id="projects" class="admin-tab-content">
        <h2>Projects</h2>
        <p>View and manage all your projects.</p>
      </div>
    </div>
 
  
   <!-- --------------------------------------------- Admin Dashboard End -------------------------------------- -->
    
    	
    	
   <% }else{%>
    	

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
        	
    	
    	
    	
    <%} %>
   
    
    <script src="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.8/index.global.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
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
     // Add event listeners to sidebar links
        const adminTabs = document.querySelectorAll('.admin-sidebar .admin-tab');
        const adminTabContents = document.querySelectorAll('.admin-tab-content');

        adminTabs.forEach(tab => {
          tab.addEventListener('click', (e) => {
            e.preventDefault();

            // Remove active class from all tabs and tab contents
            adminTabs.forEach(t => t.classList.remove('active'));
            adminTabContents.forEach(content => content.classList.remove('active'));

            // Add active class to the clicked tab and corresponding tab content
            tab.classList.add('active');
            const target = tab.getAttribute('href');
            document.querySelector(target).classList.add('active');
          });
        });
        $(document).ready(function () {
        	  // Initialize DataTable
        	  $('#project-categories-table').DataTable({
        	    paging: true,
        	    searching: true,
        	    ordering: true,
        	    info: true,
        	    responsive: true,
        	  });

        	  // Add Category Button Functionality
        	  $('#add-category-btn').on('click', function () {
        	    const table = $('#project-categories-table').DataTable();
        	    const rowCount = table.rows().count() + 1;

        	    table.row.add([
        	      rowCount,
        	      '<input type="text" placeholder="Enter category" class="pc-input">',
        	      '<input type="text" placeholder="Enter description" class="pc-input">',
        	      `<select class="pc-status-select">
        	          <option value="active">Active</option>
        	          <option value="inactive">Inactive</option>
        	        </select>`,
        	      `<button class="pc-edit-btn">Save</button>
        	       <button class="pc-delete-btn">Delete</button>`
        	    ]).draw(false);
        	  });

        	  // Delete Button Functionality
        	  $('#project-categories-table').on('click', '.pc-delete-btn', function () {
        	    const table = $('#project-categories-table').DataTable();
        	    const row = $(this).closest('tr');
        	    table.row(row).remove().draw();
        	  });

        	  // Edit Button Functionality
        	  $('#project-categories-table').on('click', '.pc-edit-btn', function () {
        	    const row = $(this).closest('tr');
        	    const categoryCell = row.find('td').eq(1);
        	    const descCell = row.find('td').eq(2);
        	    const categoryInput = categoryCell.find('input');
        	    const descInput = descCell.find('input');

        	    if (categoryInput.length && descInput.length) {
        	      categoryCell.text(categoryInput.val());
        	      descCell.text(descInput.val());
        	    }
        	  });
        	});

    </script>
    <%@ page import="com.liferay.portal.kernel.model.Role" %>
<%@ page import="com.liferay.portal.kernel.model.User" %>
<%@ page import="com.liferay.portal.kernel.service.RoleLocalServiceUtil" %>
<%@ page import="com.liferay.portal.kernel.util.WebKeys" %>
<%@ page import="com.liferay.portal.kernel.theme.ThemeDisplay" %>

