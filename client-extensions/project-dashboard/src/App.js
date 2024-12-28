import React from 'react'
import { ActivityIcon, Add, CalendarIcon, Connected, Court4, Document, Expenses, FeeReceived, Next, Notes, TeamIcon, Timesheet, Update } from "./icons";
import './App.css';
import Marquee from "react-fast-marquee";
import 'bootstrap/dist/css/bootstrap.min.css';
import 'bootstrap/dist/js/bootstrap.bundle.min.js';
import 'bootstrap-icons/font/bootstrap-icons.css';

export default function App() {
  return (
    <div className="container-fluid">
      <section className="caseSec">
        <div className="row mb-4">
          <div className="col-md-5">
            <h2 className="caseheading">
            Passport Studios
            </h2>
          </div>
          <div className="col-lg-4">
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
          <div className="col-lg-4">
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
                        Current Status:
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
                    Project Type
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
                          Type:
                        </div>
                      </div>
                      <div className="col border">
                        <div className="caseNumber">
                          Residential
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
                  </div>
                </div>
              </div>
            </div>
            <div className="card px-0 mb-4">
            <div className="caseCard">
              <div className={`card-header d-flex justify-content-between caseCards`}>
                  <h2>  Your Clients (Petitioner)</h2>
                  <div className={`d-flex caseLink`}>
                    <Update/>
                    <a className="nav-link ms-2" href="#">Update</a>
                  </div>
                </div>
              </div>
              <div className="card-body border-light">
                <p className="caseBodyGrey">Patanjali Foods Ltd West Bengal</p>
              </div>
            </div>
            <div className="card px-0 mb-4">
            <div className="caseCard">
              <div className={`card-header d-flex justify-content-between caseCards`}>
                  <h2> Opponents (Respondent)</h2>
                  <div className={`d-flex caseLink`}>
                    <Add color="#FDD106"/>
                    <a className="nav-link ms-2" href="#">Add Opponent</a>
                  </div>
                </div>
              </div>
              <div className="card-body border-light">
                <p className="caseBodyGrey">No opponents were added.</p>
              </div>
            </div>
            <div className="card px-0 mb-4">
            <div className="caseCard">
              <div className={`card-header d-flex justify-content-between caseCards`}>
                  <h2> Opponent Advocates (Respondent)</h2>
                  <div className={`d-flex caseLink`}>
                    <Add color="#FDD106"/>
                    <a className="nav-link ms-2" href="#">Add Opponent Advocates</a>
                  </div>
                </div>
              </div>
              <div className="card-body border-light">
                <p className="caseBodyGrey">No opponents were added.</p>
              </div>
            </div>
            <div className="card px-0 mb-4">
            <div className="caseCard">
              <div className={`card-header d-flex caseCards`}>
                  <h2>  Hearings Date History</h2>
                </div>
              </div>
              <div className="card-body border-light">
                <p className="caseBodyGrey">No hearings were recorded for this case</p>
              </div>
            </div>
          </div>
            <div className={`col-lg-8 tabsWrapper`}>
            <ul className="nav nav-pills mb-3" id="pills-tab" role="tablist">
              <li class="nav-item" role="presentation">
                <button className="nav-link active" id="pills-activity-tab" data-bs-toggle="pill" data-bs-target="#pills-activity" type="button" role="tab" aria-controls="pills-activity" aria-selected="true"><ActivityIcon/>Activity / History</button>
              </li>
              <li class="nav-item" role="presentation">
               < button className="nav-link" id="pills-TeamMembers-tab" data-bs-toggle="pill" data-bs-target="#pills-TeamMembers" type="button" role="tab" aria-controls="pills-TeamMembers" aria-selected="false"><TeamIcon/>Team Members</button>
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
              <li class="nav-item" role="presentation">
                <button className="nav-link" id="pills-fee-tab" data-bs-toggle="pill" data-bs-target="#pills-fee" type="button" role="tab" aria-controls="pills-fee" aria-selected="false"><FeeReceived/> Fee Received</button>
              </li>
            </ul>
            <div className="tab-content" id="pills-tabContent">
              <div className="tab-pane fade show active" id="pills-activity" role="tabpanel" aria-labelledby="pills-activity-tab" tabindex="0">
                <div className="activityFormWrapper">
                  {/* <CustomEditor/> */}
                  Editor
                  <form>
                    <div className="d-flex gap-5">
                      <div >
                        <h2>Would you like to inform client(s)?</h2>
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
                      <div >
                        <h2>Would you like to record next hearing date or resolution?</h2>
                        <div className="radioWrapper">
                        <label htmlFor="hearingYes">
                          <input type="radio" name="heaaringInfo" id="hearingYes" value="yes"/>
                          <span>Yes</span>
                        </label>
                        <label htmlFor="hearingNo">
                          <input type="radio" name="heaaringInfo" id="hearingNo" value="no"/>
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
                    <h6>John Doe</h6>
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
                    <p className="mb-1">GST APL-02 (2).pdf</p>
                  </div>
                </div>
                </div>
                <div className={`activityFormWrapper mt-3`}>
                  <div className="documentReviewWrapper">
                    <h6>John Doe</h6>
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
                    <p className="mb-1">GST APL-02 (2).pdf</p>
                  </div>
                </div>
                </div>
                <div className={`activityFormWrapper mt-3`}>
                  <div className="documentReviewWrapper">
                    <h6>John Doe</h6>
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
                    <p className="mb-1">GST APL-02 (2).pdf</p>
                  </div>
                  <div className="documentWrapper">
                    <h2 className="mb-1">Added Attachment</h2>
                    <p className="mb-1">GST APL-02 (2).pdf</p>
                  </div>
                  <div className="documentWrapper">
                    <h2 className="mb-1">Added Attachment</h2>
                    <p className="mb-1">GST APL-02 (2).pdf</p>
                  </div>
                </div>
                </div>
                <div className={`activityFormWrapper mt-3`}>
                  <div className="documentReviewWrapper">
                    <h6>John Doe</h6>
                    <div className="timestampWrapper">
                      <span className="timestamp">
                        <CalendarIcon color="#898989"/>
                        <span>10-09-2024</span>
                      </span>
                      <span className="timestamp">
                        <CalendarIcon color="#898989"/>
                        <span>17:26</span>
                      </span>
                    </div>
                  </div>
                  <hr className="horizontalRow"/>
                  <div className="d-flex flex-wrap gap-4">
                  <div className="documentWrapper">
                    <h2 className="mb-1">Added Attachment</h2>
                    <p className="mb-1">GST APL-02 (2).pdf</p>
                  </div>
                </div>
                </div>
              </div>
              <div class="tab-content" id="pills-tabContent">
                <div class="tab-pane fade" id="pills-TeamMembers" role="tabpanel" aria-labelledby="pills-TeamMembers-tab" tabindex="0">
                  <div className="activityFormWrapper">
                    <div className="documentReviewWrapper">
                      <h4>Team Members(8)</h4>
                    </div>
                    <div class="btn-group">
                      <button class="btn btn-secondary dropdown-toggle" type="button" id="dropdownMenuButton" data-bs-toggle="dropdown" aria-expanded="false">
                       Select Members to assign to this case
                      </button>
                      <ul class="dropdown-menu" aria-labelledby="dropdownMenuButton">
                      <li><a class="dropdown-item" href="#">Menu item</a></li>
                      <li><a class="dropdown-item" href="#">Menu item</a></li>
                      <li><a class="dropdown-item" href="#">Menu item</a></li>
                      </ul>
                    </div>                 

                  </div>
                </div>
              </div>
              <div class="tab-pane fade" id="pills-Documents" role="tabpanel" aria-labelledby="pills-Documents-tab" tabindex="0">Documents</div>
              {/* new tabs content */}
              
              <div class="tab-pane fade" id="pills-notes" role="tabpanel" aria-labelledby="pills-notes-tab" tabindex="0">notes</div>
              <div class="tab-pane fade" id="pills-to-dos" role="tabpanel" aria-labelledby="pills-to-dos-tab" tabindex="0">to-dos</div>
              <div class="tab-pane fade" id="pills-connected" role="tabpanel" aria-labelledby="pills-connected-tab" tabindex="0">connected</div>
              
              <div class="tab-pane fade" id="pills-timesheet" role="tabpanel" aria-labelledby="pills-timesheet-tab" tabindex="0">timesheet</div>
              <div class="tab-pane fade" id="pills-expenses" role="tabpanel" aria-labelledby="pills-expenses-tab" tabindex="0">expenses</div>
              <div class="tab-pane fade" id="pills-fee" role="tabpanel" aria-labelledby="pills-fee-tab" tabindex="0">fee</div>
            </div>
            </div>
        </div>
      </section>
    </div>
  )
}
