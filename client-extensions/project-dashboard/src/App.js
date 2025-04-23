import React, { useState, useEffect } from 'react'
import { ActivityIcon, Add, CalendarIcon, Connected, Court4, Document, Expenses, FeeReceived, Next, Notes, TeamIcon, Timesheet, Update } from "./icons";
import './App.css';
import Marquee from "react-fast-marquee";
import 'bootstrap/dist/css/bootstrap.min.css';
import 'bootstrap/dist/js/bootstrap.bundle.min.js';
import 'bootstrap-icons/font/bootstrap-icons.css';
import ReactQuill from 'react-quill';
import 'react-quill/dist/quill.snow.css';
import ProjectMembers from './components/projectMembers';
import LiferayFoldersDocuments from './components/document';
import DatePicker, { DateObject } from "react-multi-date-picker";
import EnhancedFolderDropdown from './components/connected';
import AddTimesheet from './components/AddTimesheet';
import ExpenseAll from './components/AllExpenses';


export default function App() {
  const [value, setValue] = useState('');
  const [dateValue, setDateValue] = useState([new DateObject().subtract(4, "days"),new DateObject().add(4, "days")]);
  const [projectDetails, setProjectDetails] = useState({});
   const [userDetails, setUserDetailsDetails] = useState([]);
  if (userDetails.length > 0) {
  const firstUser = userDetails[0];
  console.log('First user full name:', `${firstUser.givenName}`);
}

const [departmentDetails, setDepartmentData] = useState([]);
const [selectedDepartment, setSelectedDepartment] = useState('');
const [selectedUser, setSelectedUser] = useState('');

  const modules = {
    toolbar: [
      [{ 'header': [1, 2, false] }],
      ['bold', 'italic', 'underline','strike', 'blockquote'],
      [{'list': 'ordered'}, {'list': 'bullet'}, {'indent': '-1'}, {'indent': '+1'}],
      ['link', 'image'],
      ['clean']
    ],
  };
  
  useEffect(() => {
  const queryParams = new URLSearchParams(window.location.search);
  const projectTitle = queryParams.get("projectTitle");
  const projectCategory = queryParams.get("projectCategory");

  if (!projectTitle || !projectCategory) {
    console.log("Project details missing in URL");
    return;
  }

  const fetchData = async () => {
    try {
      const externalRes = await fetch("https://gaurs.giksindia.com/o/c/projectcreationadditionaldetails/?page=1&pageSize=100", {
        method: "GET",
        headers: {
          Authorization: "Basic " + btoa("admin@gaurs.giksindia.com:Giks@123"),
          "Content-Type": "application/json",
          Accept: "application/json",
        },
      });

      const externalUsersData = await externalRes.json();
      const externalUsers = externalUsersData.items || [];
      
       console.log("Parsed project data:", externalUsers);

      const filteredUsers = externalUsers.filter(
        (user) =>
          user.projectTitle === projectTitle &&
          user.projectCategory === projectCategory
      );
      
       console.log("Filtered project data:", filteredUsers);

      if (filteredUsers.length > 0) {
        setProjectDetails(filteredUsers[0]); // Store full user data
      }
    } catch (error) {
      console.error("Error fetching users:", error);
    }
  };

  fetchData();
}, []);


useEffect(() => {
  const fetchData = async () => {
    try {
      const response = await fetch(
        'https://gaurs.giksindia.com/o/headless-admin-user/v1.0/user-accounts?page=1&pageSize=100',
        {
          method: 'GET',
          headers: {
            Authorization: 'Basic ' + btoa('admin@gaurs.giksindia.com:Giks@123'),
            'Content-Type': 'application/json',
            Accept: 'application/json',
          },
        }
      );

      const data = await response.json();
      setUserDetailsDetails(data.items || []);
      console.error("parse data is :", setUserDetailsDetails);
    } catch (error) {
      console.error('Error fetching user data:', error);
    }
  };

  fetchData();
}, []);


useEffect(() => {
  const fetchData = async () => {
    try {
      const response = await fetch(
        'https://gaurs.giksindia.com/o/c/departments/?page=1&pageSize=100',
        {
          method: 'GET',
          headers: {
            Authorization: 'Basic ' + btoa('admin@gaurs.giksindia.com:Giks@123'),
            'Content-Type': 'application/json',
            Accept: 'application/json',
          },
        }
      );

      const departmentData = await response.json();
      setDepartmentData(departmentData.items || []);
      console.error("department data is :", setDepartmentData);
    } catch (error) {
      console.error('Error fetching user data:', error);
    }
  };

  fetchData();
}, []);




const postData = async () => {
    try {
      const plainText = value.replace(/<[^>]+>/g, ''); // remove HTML tags
      const formattedDate = new Date(dateValue).toISOString().split('T')[0];

      const response = await fetch('https://gaurs.giksindia.com/o/c/projecttodoses/', {
        method: 'POST',
        headers: {
          'Authorization': 'Basic ' + btoa('admin@gaurs.giksindia.com:Giks@123'),
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({
          createToDos: plainText,
          relatedTo: selectedDepartment,
          assignTo: selectedUser,
          dueDate: formattedDate,
        }),
      });

      if (response.ok) {
        const data = await response.json();
        console.log('To-do created:', data);
      } else {
        const errorText = await response.text();
        console.error('Error creating to-do:', errorText);
      }
    } catch (error) {
      console.error('Error posting data:', error);
    }
  };






  return (
    <div className="container-fluid">
      <section className="caseSec">
        <div className="row mb-4">
          <div className="col-md-3">
            <h2 className="caseheading">
           {projectDetails.projectTitle || 'Not Available'}
            </h2>
          </div>
          <div className="col-lg-6">
            <div className="casegrey">
              <span className="casebar">
                <span>
                  <Next />
                </span>
                Latest Updates
              </span>
              <Marquee>
              The current version (2.0) of the document is under review and may have limited functionality. Please stay tuned for updates.
              </Marquee>
            </div>
          </div>
          <div className="col-lg-3">
            <div className="casecalender">
              <span className="casespan">
                <CalendarIcon />
                <h2 className="casecal">Project Calendar</h2>
              </span>
              <span className="casespan">
                <CalendarIcon />
                <a href="/workflow-approval" className="" target='_blank' style={{ textDecoration: 'none' }}>
                  <h2 className="casecal" style={{ margin: 0, padding: 0,}}>Pending Documents</h2>
                </a>

              </span>
            </div>
          </div>
        </div>
      </section>

      <section className="caseacc">
        <div className="row pb-4">
          <div className="col-lg-3">
            <div className="accordion" id="accordionExample">
              <div className="accordion-item mb-3">
                <h2 className="accordion-header" id="headingOne">
                  <button
                    className="accordion-button"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#collapseOne"
                    aria-expanded="true"
                    aria-controls="collapseOne"
                  >
                    Project Information
                  </button>
                </h2>
                <div
                  id="collapseOne"
                  className="accordion-collapse collapse show"
                  aria-labelledby="headingOne"
                  data-bs-parent="#accordionExample"
                >
                  <div class="accordion-body px-0">
                    <div className="row g-0">
                      <div className="col border">
                        <div className="caseName">Location:</div>
                      </div>
                      <div className="col border">
                        <div className="caseNumber">
                         {projectDetails.location || 'Not Available'}
                        </div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                          <div className="caseName">
                          Appartment Type:
                        </div>
                      </div>
                      <div className="col border">
                        <div className="caseNumber">
                           {projectDetails.apartmentType || 'Not Available'}
                        </div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className="caseName">
                          Cost:
                        </div>
                      </div>
                      <div className="col border">
                        <div className="caseNumber">
                        {projectDetails.cost || 'Not Available'}
                        </div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className="caseName">
                          Total Number of Units:
                        </div>
                      </div>
                      <div className="col border">
                        <div className="caseNumber">
                          {projectDetails.totalNumberOfUnits || 'Not Available'}
                        </div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className="caseName">
                          Total Numbers of Floor:
                        </div>
                      </div>
                      <div className="col border">
                        <div className="caseNumber">
                         {projectDetails.totalNumberOfFloor || 'Not Available'}
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
              <div className="accordion-item mb-3">
                <h2 className="accordion-header" id="headingTwo">
                  <button
                    className="accordion-button collapsed"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#collapseTwo"
                    aria-expanded="false"
                    aria-controls="collapseTwo"
                  >
                    Project Status
                  </button>
                </h2>
                <div
                  id="collapseTwo"
                  class="accordion-collapse collapse"
                  aria-labelledby="headingTwo"
                  data-bs-parent="#accordionExample"
                >
                  <div class="accordion-body px-0">
                    <div className="row g-0">
                      <div className="col border">
                        <div className="caseName">
                          Status:
                        </div>
                      </div>
                      <div className="col border">
                        <div className="caseNumber">
                        Under Construction
                        </div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className="caseName">
                          All Approvals:
                        </div>
                      </div>
                      <div className="col border">
                        <div className="caseNumber">
                        In place
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
              <div class="accordion-item mb-3">
                <h2 class="accordion-header" id="headingThree">
                  <button
                    class="accordion-button collapsed"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#collapseThree"
                    aria-expanded="false"
                    aria-controls="collapseThree"
                  >
                    Project Details
                  </button>
                </h2>
                <div
                  id="collapseThree"
                  class="accordion-collapse collapse"
                  aria-labelledby="headingThree"
                  data-bs-parent="#accordionExample"
                >
                  <div class="accordion-body px-0">
                    <div className="row g-0">
                      <div className="col border">
                        <div className="caseName">Lift:</div>
                      </div>
                      <div className="col border">
                        <div className="caseNumber">
                        SEPARATE LIFTS3 Nos. of Lifts shared by Banquet & Community Services + 1 Service Lift , Specification of Lifts Finish for Inside and Outside.
                        </div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className="caseName">Total Number of Units:</div>
                      </div>
                      <div className="col border">
                        <div className="caseNumber">
                        {projectDetails.totalNumberOfUnits || 'Not Available'}
                        </div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className="caseName">Total no. of floors:</div>
                      </div>
                      <div className="col border">
                        <div className="caseNumber">
                        {projectDetails.totalNumberOfFloor || 'Not Available'}
                        </div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className="caseName">Vital Project Related Information:</div>
                      </div>
                      <div className="col border">
                        <div className="caseNumber">
                        AIR CONDITIONINGOnly Provision of split AC in suites , FLOOR TO FLOOR HEIGHT3000mm Approx. Floor to Floor (As per Sanction)
                        </div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className="caseName">STP:</div>
                      </div>
                      <div className="col border">
                        <div className="caseNumber">
                        IN BASEMENTAs per Design
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            {/* 
            <div className="card px-0 mb-4">
            <div className="caseCard">
              <div className={`card-header d-flex justify-content-between caseCards`}>
                  <h2> Consultant</h2>
                  <div className={`d-flex caseLink`}>
                    <Add color="#FDD106"/>
                    <a
                className="nav-link ms-2"
                href="#"
                data-bs-toggle="modal"
                data-bs-target="#addConsultantModal"
            >
                Add Consultant
            </a>
                  
 


                    <div
                className="modal fade"
                id="addConsultantModal"
                tabIndex="-1"
                aria-labelledby="addConsultantModalLabel"
                aria-hidden="true"
            >
                <div className="modal-dialog">
                    <div className="modal-content">
                        <div className="modal-header bg-primary text-white">
                            <h5 className="modal-title" id="addConsultantModalLabel">
                                Add Consultant - Gaurs Group
                            </h5>
                            <button
                                type="button"
                                className="btn-close"
                                data-bs-dismiss="modal"
                                aria-label="Close"
                            ></button>
                        </div>
                        <div className="modal-body">
                            <form>
                                <div className="mb-3">
                                    <label htmlFor="consultantName" className="form-label">
                                        Consultant Name
                                    </label>
                                    <input
                                        type="text"
                                        className="form-control"
                                        id="consultantName"
                                        placeholder="Enter consultant name"
                                        required
                                    />
                                </div>
                                <div className="mb-3">
                                    <label htmlFor="consultantEmail" className="form-label">
                                        Email Address
                                    </label>
                                    <input
                                        type="email"
                                        className="form-control"
                                        id="consultantEmail"
                                        placeholder="Enter email address"
                                        required
                                    />
                                </div>
                                <div className="mb-3">
                                    <label htmlFor="consultantPhone" className="form-label">
                                        Phone Number
                                    </label>
                                    <input
                                        type="tel"
                                        className="form-control"
                                        id="consultantPhone"
                                        placeholder="Enter phone number"
                                        required
                                    />
                                </div>
                                <div className="mb-3">
                                    <label htmlFor="consultantExpertise" className="form-label">
                                        Area of Expertise
                                    </label>
                                    <textarea
                                        className="form-control"
                                        id="consultantExpertise"
                                        rows="3"
                                        placeholder="Enter area of expertise"
                                        required
                                    ></textarea>
                                </div>
                                <div className="text-end">
                                    <button type="submit" className="btn btn-primary">
                                        Save Consultant
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>

            

                  </div>
                </div>
              </div>
              <div className="card-body border-light">
              <p><strong>Rameet Jain</strong> - Administrator</p>
              <p><strong>Priyanka Johar</strong> - Structure</p>
              <p><strong>Pankaj Chaddah</strong> - Architecture</p>
            </div>

            </div>

            */}
            
            
            <div className="card px-0 mb-4">
            <div className="caseCard">
              <div className={`card-header d-flex caseCards`}>
                  <h2>  Important Dates</h2>
                </div>
              </div>
              <div className="card-body border-light">
              <p><strong>January 8, 2025:</strong> New Project Launch</p>
              <p><strong>March 15, 2025:</strong> Company Annual Meeting</p>
              <p><strong>June 1, 2025:</strong> Team Performance Review</p>
              <p><strong>September 20, 2025:</strong> Product Update Release</p>
              <p><strong>November 10, 2025:</strong> Marketing Campaign Start</p>

              </div>
            </div>
          </div>
            <div className={`col-lg-9 tabsWrapper`}>
            <ul className="nav nav-pills mb-3" id="pills-tab" role="tablist">
              <li class="nav-item" role="presentation">
                <button className="nav-link active" id="pills-activity-tab" data-bs-toggle="pill" data-bs-target="#pills-activity" type="button" role="tab" aria-controls="pills-activity" aria-selected="true"><ActivityIcon/>Activity / History</button>
              </li>
              <li class="nav-item" role="presentation">
               < button className="nav-link" id="pills-TeamMembers-tab" data-bs-toggle="pill" data-bs-target="#pills-TeamMembers" type="button" role="tab" aria-controls="pills-TeamMembers" aria-selected="false"><TeamIcon/>Project Members</button>
              </li>
              <li class="nav-item" role="presentation">
                <button className="nav-link" id="pills-Documents-tab" data-bs-toggle="pill" data-bs-target="#pills-Documents" type="button" role="tab" aria-controls="pills-Documents" aria-selected="false"><Document/>Documents</button>
              </li>
              {/* Other new tabs */}
              {/* <li class="nav-item" role="presentation">
                <button className="nav-link" id="pills-notes-tab" data-bs-toggle="pill" data-bs-target="#pills-notes" type="button" role="tab" aria-controls="pills-notes" aria-selected="false"><Notes/>Note sheet </button>
              </li> */}
              <li class="nav-item" role="presentation">
                <button className="nav-link" id="pills-to-dos-tab" data-bs-toggle="pill" data-bs-target="#pills-to-dos" type="button" role="tab" aria-controls="pills-to-dos" aria-selected="false"><Court4/>To-Dos</button>
              </li>
              {/* <li class="nav-item" role="presentation">
                <button className="nav-link" id="pills-connected-tab" data-bs-toggle="pill" data-bs-target="#pills-connected" type="button" role="tab" aria-controls="pills-connected" aria-selected="false"><Connected/>Connected</button>
              </li>
              <li class="nav-item" role="presentation">
                <button className="nav-link" id="pills-timesheet-tab" data-bs-toggle="pill" data-bs-target="#pills-timesheet" type="button" role="tab" aria-controls="pills-timesheet" aria-selected="false"><Timesheet/> Timesheet</button>
              </li>
              <li class="nav-item" role="presentation">
                <button className="nav-link" id="pills-expenses-tab" data-bs-toggle="pill" data-bs-target="#pills-expenses" type="button" role="tab" aria-controls="pills-expenses" aria-selected="false"><Expenses/>Expenses</button>
              </li> */}
            </ul>
            <div className="tab-content" id="pills-tabContent">
              <div className="tab-pane fade show active" id="pills-activity" role="tabpanel" aria-labelledby="pills-activity-tab" tabindex="0">
                <div className="activityFormWrapper">
                  <ReactQuill theme='snow' value={value} onChange={setValue} modules={modules} />
                  <form>
                    <div className="d-flex gap-5">
                      <div >
                        <h2>Would you like to inform Consultant(s)?</h2>
                        <div className="radioWrapper">
                        <label htmlFor="informClientYes">
                          <input type="radio" name="informClient" id="informClientYes" value="yes"/>
                          <span>Yes</span>
                        </label>
                        <label htmlFor="informClientNo">
                          <input type="radio" name="informClient" id="informClientNo" value="no"/>
                          <span>No</span>
                        </label>
                        </div>
                      </div>
                    </div>
                    <button type="button" className="commonButton btn mt-3">Submit </button>
                  </form>
                </div>
                <div className={`activityFormWrapper mt-3`}>
                  <div className="documentReviewWrapper">
                    <h6>Gaur Admin</h6>
                    <div className="timestampWrapper">
                      <span className="timestamp">
                        <CalendarIcon color="#898989"/>
                        <span>10-09-2024</span>
                      </span>
                      <span className="timestamp">
                        <CalendarIcon color="#898989"/>
                        <span>12:41</span>
                      </span>
                    </div>
                  </div>
                  <hr className="horizontalRow"/>
                  <div className="d-flex flex-wrap gap-4">
                  <div className="documentWrapper">
                    <h2 className="mb-1">Added Attachment</h2>
                    <p className="mb-1">Drawing Document (2).pdf</p>
                  </div>
                </div>
                </div>
                <div className={`activityFormWrapper mt-3`}>
                  <div className="documentReviewWrapper">
                    <h6>Arjun Rawat </h6>
                    <div className="timestampWrapper">
                      <span className="timestamp">
                        <CalendarIcon color="#898989"/>
                        <span>10-09-2024</span>
                      </span>
                      <span className="timestamp">
                        <CalendarIcon color="#898989"/>
                        <span>12:41</span>
                      </span>
                    </div>
                  </div>
                  <hr className="horizontalRow"/>
                  <div className="d-flex flex-wrap gap-4">
                  <div className="documentWrapper">
                    <h2 className="mb-1">Added Attachment</h2>
                    <p className="mb-1">RGI APL-02 (2).pdf</p>
                  </div>
                </div>
                </div>
              </div>
              <div class="tab-content" id="pills-tabContent">
                <div class="tab-pane fade" id="pills-TeamMembers" role="tabpanel" aria-labelledby="pills-TeamMembers-tab" tabindex="0">
                  <div className="activityFormWrapper">
                    <div className="documentReviewWrapper">
                        <ProjectMembers />
                    </div>            
                  </div>
                </div>
              </div>
              <div class="tab-pane fade" id="pills-Documents" role="tabpanel" aria-labelledby="pills-Documents-tab" tabindex="0">
  <div class="documents-table-wrapper">
    <LiferayFoldersDocuments />
  </div>
</div>
              {/* new tabs content */}
              
              <div class="tab-pane fade" id="pills-notes" role="tabpanel" aria-labelledby="pills-notes-tab" tabindex="0">
                <div className="activityFormWrapper">
                  <ReactQuill theme='snow' value={value} onChange={setValue} modules={modules} />
                  <form>
                    <button type="button" className="commonButton btn mt-3">Submit </button>
                  </form>
                </div>
                <div className={`activityFormWrapper mt-3`}>
                  <div className="documentReviewWrapper">
                    <h6>Gaur Admin</h6>
                    <div className="timestampWrapper">
                      <span className="timestamp">
                        <CalendarIcon color="#898989"/>
                        <span>10-09-2024</span>
                      </span>
                      <span className="timestamp">
                        <CalendarIcon color="#898989"/>
                        <span>12:41</span>
                      </span>
                    </div>
                  </div>
                  <hr className="horizontalRow"/>
                  <div className="d-flex flex-wrap gap-4">
                  <div className="documentWrapper">
                    <h2 className="mb-1">Added Attachment</h2>
                    <p className="mb-1">Drawing Document (2).pdf</p>
                  </div>
                </div>
                </div>
                <div className={`activityFormWrapper mt-3`}>
                  <div className="documentReviewWrapper">
                    <h6>Arjun Rawat </h6>
                    <div className="timestampWrapper">
                      <span className="timestamp">
                        <CalendarIcon color="#898989"/>
                        <span>10-09-2024</span>
                      </span>
                      <span className="timestamp">
                        <CalendarIcon color="#898989"/>
                        <span>12:41</span>
                      </span>
                    </div>
                  </div>
                  <hr className="horizontalRow"/>
                  <div className="d-flex flex-wrap gap-4">
                  <div className="documentWrapper">
                    <h2 className="mb-1">Added Attachment</h2>
                    <p className="mb-1">RGI APL-02 (2).pdf</p>
                  </div>
                </div>
                </div>
              </div>
              
              <div class="tab-pane fade" id="pills-to-dos" role="tabpanel" aria-labelledby="pills-to-dos-tab" tabindex="0">
              <div className="activityFormWrapper">
                <h4>Create To-dos</h4>
              <ReactQuill theme='snow' value={value} onChange={setValue} modules={modules} />
                <div className="to-dos-outer">
                <div className="enhanced-select-container">
                
               <div className="enhanced-folder-dropdown">
			     <label>Related To:</label>
<select
className="enhanced-folder-select"
value={selectedDepartment}
onChange={(e) => setSelectedDepartment(e.target.value)} // Set selected department
>
<option value="">Please Select</option>
{departmentDetails.map((data) => (
  <option 
  key={`${data.department}`}
  value={`${data.department}`}
>
    {data.department}
  </option>
))}
</select>

			  </div>

<div className="enhanced-folder-dropdown">
      <label>Assign To:</label>
<select
  className="enhanced-folder-select"
  value={selectedUser}
  onChange={(e) => setSelectedUser(e.target.value)} // Save selected name
>
  <option value="">Please Select</option>
  {userDetails.map((user) => (
    <option
      key={`${user.givenName}-${user.familyName}`}
      value={`${user.givenName} ${user.familyName}`} // 👈 value is name
    >
      {user.givenName} {user.familyName}
    </option>
  ))}
</select>


</div>



                </div>
                </div>
                <div class="d-flex flex-column">
                  <label>Please Select the due Date</label>
              <DatePicker value={dateValue} onChange={setDateValue} range dateSeparator=' to '/>
              </div>
              <button type="button" className="commonButton btn mt-3" onClick={postData}>Submit </button>
              </div>
              </div>
              {/* <div class="tab-pane fade" id="pills-connected" role="tabpanel" aria-labelledby="pills-connected-tab" tabindex="0">
                <EnhancedFolderDropdown />
              </div>
              
              <div class="tab-pane fade" id="pills-timesheet" role="tabpanel" aria-labelledby="pills-timesheet-tab" tabindex="0">
               <AddTimesheet />
              </div>
              <div class="tab-pane fade" id="pills-expenses" role="tabpanel" aria-labelledby="pills-expenses-tab" tabindex="0">
                <ExpenseAll />
              </div> */}
            </div>
            </div>
        </div>
      </section>
    </div>
  )
}
