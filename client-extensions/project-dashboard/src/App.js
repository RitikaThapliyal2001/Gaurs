import React, { useState } from 'react'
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

export default function App() {
  
  const [value, setValue] = useState('');
  const [dateValue, setDateValue] = useState([new DateObject().subtract(4, "days"),new DateObject().add(4, "days")]);

  const modules = {
    toolbar: [
      [{ 'header': [1, 2, false] }],
      ['bold', 'italic', 'underline','strike', 'blockquote'],
      [{'list': 'ordered'}, {'list': 'bullet'}, {'indent': '-1'}, {'indent': '+1'}],
      ['link', 'image'],
      ['clean']
    ],
  };

  return (
    <div className="container-fluid">
      <section className="caseSec">
        <div className="row mb-4">
          <div className="col-md-3">
            <h2 className="caseheading">
            Passport Studios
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
                <h2 className="casecal">Project Documents</h2>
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
                          Ajantapuram , Ghaziabad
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
                          Studios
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
                        30.37 Lakhs Onwards*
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
                          270 Units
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
                        <div className="caseNumber">10</div>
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
                    Specification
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
                        270 Units
                        </div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className="caseName">Total no. of floors:</div>
                      </div>
                      <div className="col border">
                        <div className="caseNumber">
                        10 (3rd, 4th, 5th, 6th, 7th, 8th, 9th, 10th, 11th, 12th floor)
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
                    {/* ------------- Consultant form hard code ---------------------------------------------- */}
 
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
                                <div className="mb-3">
                                    <label htmlFor="propertyLocation" className="form-label">
                                        Preferred Property Location
                                    </label>
                                    <select
                                        className="form-select"
                                        id="propertyLocation"
                                        required
                                    >
                                        <option value="" disabled selected>
                                            Select location
                                        </option>
                                        <option value="Noida">Noida</option>
                                        <option value="Ghaziabad">Ghaziabad</option>
                                        <option value="Greater Noida">Greater Noida</option>
                                        <option value="Delhi">Delhi</option>
                                    </select>
                                </div>
                                <div className="mb-3">
                                    <label htmlFor="budgetRange" className="form-label">
                                        Budget Range
                                    </label>
                                    <input
                                        type="number"
                                        className="form-control"
                                        id="budgetRange"
                                        placeholder="Enter your budget (in INR)"
                                        required
                                    />
                                </div>
                                <div className="mb-3">
                                    <label htmlFor="propertyType" className="form-label">
                                        Property Type
                                    </label>
                                    <select
                                        className="form-select"
                                        id="propertyType"
                                        required
                                    >
                                        <option value="" disabled selected>
                                            Select property type
                                        </option>
                                        <option value="Residential">Residential</option>
                                        <option value="Commercial">Commercial</option>
                                        <option value="Industrial">Industrial</option>
                                        <option value="Land">Land</option>
                                    </select>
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
                <p className="caseBodyGrey">No Consultant were added.</p>
              </div>
            </div>
            <div className="card px-0 mb-4">
            <div className="caseCard">
              <div className={`card-header d-flex caseCards`}>
                  <h2>  Important Dates</h2>
                </div>
              </div>
              <div className="card-body border-light">
                <p className="caseBodyGrey">No Important Dates</p>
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
              <li class="nav-item" role="presentation">
                <button className="nav-link" id="pills-notes-tab" data-bs-toggle="pill" data-bs-target="#pills-notes" type="button" role="tab" aria-controls="pills-notes" aria-selected="false"><Notes/>Notes</button>
              </li>
              <li class="nav-item" role="presentation">
                <button className="nav-link" id="pills-to-dos-tab" data-bs-toggle="pill" data-bs-target="#pills-to-dos" type="button" role="tab" aria-controls="pills-to-dos" aria-selected="false"><Court4/>To-Dos</button>
              </li>
              <li class="nav-item" role="presentation">
                <button className="nav-link" id="pills-connected-tab" data-bs-toggle="pill" data-bs-target="#pills-connected" type="button" role="tab" aria-controls="pills-connected" aria-selected="false"><Connected/>Connected</button>
              </li>
              <li class="nav-item" role="presentation">
                <button className="nav-link" id="pills-timesheet-tab" data-bs-toggle="pill" data-bs-target="#pills-timesheet" type="button" role="tab" aria-controls="pills-timesheet" aria-selected="false"><Timesheet/> Timesheet</button>
              </li>
              <li class="nav-item" role="presentation">
                <button className="nav-link" id="pills-expenses-tab" data-bs-toggle="pill" data-bs-target="#pills-expenses" type="button" role="tab" aria-controls="pills-expenses" aria-selected="false"><Expenses/>Expenses</button>
              </li>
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
                    <button type="button" className="commonButton btn mt-5">Submit </button>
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
                    <button type="button" className="commonButton btn mt-5">Submit </button>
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
                    <select className="enhanced-folder-select"
                    >
                      <option value="">Please Select</option>
                      <option value="">Drawing Document</option>
                      <option value="">Work order </option>
                      <option value="">Bill and Invoice</option>
                      <option value="">BOQ/Estimates</option>
                    </select>
                  </div>

                  <div className="enhanced-folder-dropdown">
                    <label>Assign To:</label>
                    <select className="enhanced-folder-select"
                    >
                      <option value="">Please Select</option>
                      <option value="">Arjun Rawat</option>
                      <option value="">Akhilesh Negi </option>
                      <option value="">Saurav Negi </option>
                      <option value="">Ganesh Kumar</option>
                    </select>
                  </div>
                </div>
                </div>
                <div class="d-flex flex-column">
                  <label>Please Select the due Date</label>
              <DatePicker value={dateValue} onChange={setDateValue} range dateSeparator=' to '/>
              </div>
              </div>
              </div>
              <div class="tab-pane fade" id="pills-connected" role="tabpanel" aria-labelledby="pills-connected-tab" tabindex="0">
                <EnhancedFolderDropdown />
              </div>
              
              <div class="tab-pane fade" id="pills-timesheet" role="tabpanel" aria-labelledby="pills-timesheet-tab" tabindex="0">timesheet</div>
              <div class="tab-pane fade" id="pills-expenses" role="tabpanel" aria-labelledby="pills-expenses-tab" tabindex="0">expenses</div>
            </div>
            </div>
        </div>
      </section>
    </div>
  )
}
