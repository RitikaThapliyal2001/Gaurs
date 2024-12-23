import React from "react";
import { ActivityIcon, Add, CalendarIcon, Connected, Court4, Document, Expenses, FeeReceived, Next, Notes, TeamIcon, Timesheet, Update } from "./icons";
import caseStyle from "./caseview.module.css";
import Marquee from "react-fast-marquee";

const App = () => {
  return (
    <div className="container-fluid">
      <section className={caseStyle.caseSec}>
        <div className="row mb-4">
          <div className="col-md-5">
            <h2 className={caseStyle.caseheading}>
              Appeal Proceedings AD190924002846R / 2024
            </h2>
          </div>
          <div className="col-lg-4">
            <div className={caseStyle.casegrey}>
              <span className={caseStyle.casebar}>
                <span>
                  <Next />
                </span>
                Next Hearing
              </span>
              <Marquee>
                I can be a React component, multiple React components, or just
                some text.
              </Marquee>
            </div>
          </div>
          <div className="col-lg-3">
            <div className={caseStyle.casecalender}>
              <span className={caseStyle.casespan}>
                <CalendarIcon />
                <h2 className={caseStyle.casecal}>Case Calendar</h2>
              </span>
              <span className={caseStyle.casespan}>
                <CalendarIcon />
                <h2 className={caseStyle.casecal}>Case Documents</h2>
              </span>
            </div>
          </div>
        </div>
      </section>

      <section className={caseStyle.caseacc}>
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
                    Case Information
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
                        <div className={caseStyle.caseName}>
                          File Number:
                        </div>
                      </div>
                      <div className="col border">
                        <div className={caseStyle.caseNumber}>217</div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className={caseStyle.caseName}>Court:</div>
                      </div>
                      <div className="col border">
                        <div className={caseStyle.caseNumber}>
                          Department
                        </div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className={caseStyle.caseName}>
                          Department:
                        </div>
                      </div>
                      <div className="col border">
                        <div className={caseStyle.caseNumber}>
                          Department
                        </div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className={caseStyle.caseName}>
                          Authorities:
                        </div>
                      </div>
                      <div className="col border">
                        <div className={caseStyle.caseNumber}>
                          GST Appellate Authority
                        </div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className={caseStyle.caseName}>
                          Appearing Model:
                        </div>
                      </div>
                      <div className="col border">
                        <div className={caseStyle.caseNumber}>
                          Petitioner - Respondent
                        </div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className={caseStyle.caseName}>
                          Petitioner #:
                        </div>
                      </div>
                      <div className="col border">
                        <div className={caseStyle.caseNumber}>
                          PFL WB
                        </div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className={caseStyle.caseName}>
                          Is the affidavit/vakalath filed?:
                        </div>
                      </div>
                      <div className="col border">
                        <div className={caseStyle.caseNumber}>Yes</div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className={caseStyle.caseName}>
                          Affidavit Filing Date:
                        </div>
                      </div>
                      <div className="col border">
                        <div className={caseStyle.caseNumber}></div>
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
                    Case Type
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
                        <div className={caseStyle.caseName}>
                          Case Type:
                        </div>
                      </div>
                      <div className="col border">
                        <div className={caseStyle.caseNumber}>
                          Appeal Proceedings
                        </div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className={caseStyle.caseName}>
                          Classifications:
                        </div>
                      </div>
                      <div className="col border">
                        <div className={caseStyle.caseNumber}>
                          "PFL WB Refund Appeal July Aug 2021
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
                    Case Stage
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
                        <div className={caseStyle.caseName}>Stage:</div>
                      </div>
                      <div className="col border">
                        <div className={caseStyle.caseNumber}>
                          Appeal Proceedings
                        </div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className={caseStyle.caseName}>
                          Posted For:
                        </div>
                      </div>
                      <div className="col border">
                        <div className={caseStyle.caseNumber}>
                          PFL WB Refund Appeal July Aug 201
                        </div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className={caseStyle.caseName}>
                          Last Action Taken:
                        </div>
                      </div>
                      <div className="col border">
                        <div className={caseStyle.caseNumber}></div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className={caseStyle.caseName}>
                          Hearing Date:
                        </div>
                      </div>
                      <div className="col border">
                        <div className={caseStyle.caseNumber}></div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className={caseStyle.caseName}>
                          Session:
                        </div>
                      </div>
                      <div className="col border">
                        <div className={caseStyle.caseNumber}>
                          Morning
                        </div>
                      </div>
                    </div>
                    <div className="row g-0">
                      <div className="col border">
                        <div className={caseStyle.caseName}>Appeal:</div>
                      </div>
                      <div className="col border">
                        <div className={caseStyle.caseNumber}>
                          FORM GST APL-01-Appeal Order
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
            <div className="card px-0 mb-4">
            <div className={caseStyle.caseCard}>
              <div className={`card-header d-flex justify-content-between ${caseStyle.caseCards}`}>
                  <h2>  Your Clients (Petitioner)</h2>
                  <div className={`d-flex ${caseStyle.caseLink}`}>
                    <Update/>
                    <a className="nav-link ms-2" href="#">Update</a>
                  </div>
                </div>
              </div>
              <div className="card-body border-light">
                <p className={caseStyle.caseBodyGrey}>Patanjali Foods Ltd West Bengal</p>
              </div>
            </div>
            <div className="card px-0 mb-4">
            <div className={caseStyle.caseCard}>
              <div className={`card-header d-flex justify-content-between ${caseStyle.caseCards}`}>
                  <h2> Opponents (Respondent)</h2>
                  <div className={`d-flex ${caseStyle.caseLink}`}>
                    <Add color="#FDD106"/>
                    <a className="nav-link ms-2" href="#">Add Opponent</a>
                  </div>
                </div>
              </div>
              <div className="card-body border-light">
                <p className={caseStyle.caseBodyGrey}>No opponents were added.</p>
              </div>
            </div>
            <div className="card px-0 mb-4">
            <div className={caseStyle.caseCard}>
              <div className={`card-header d-flex justify-content-between ${caseStyle.caseCards}`}>
                  <h2> Opponent Advocates (Respondent)</h2>
                  <div className={`d-flex ${caseStyle.caseLink}`}>
                    <Add color="#FDD106"/>
                    <a className="nav-link ms-2" href="#">Add Opponent Advocates</a>
                  </div>
                </div>
              </div>
              <div className="card-body border-light">
                <p className={caseStyle.caseBodyGrey}>No opponents were added.</p>
              </div>
            </div>
            <div className="card px-0 mb-4">
            <div className={caseStyle.caseCard}>
              <div className={`card-header d-flex ${caseStyle.caseCards}`}>
                  <h2>  Hearings Date History</h2>
                </div>
              </div>
              <div className="card-body border-light">
                <p className={caseStyle.caseBodyGrey}>No hearings were recorded for this case</p>
              </div>
            </div>
          </div>
            <div className={`col-lg-8 ${caseStyle.tabsWrapper}`}>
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
                <div className={caseStyle.activityFormWrapper}>
                  {/* <CustomEditor/> */}
                  Editor
                  <form>
                    <div className="d-flex gap-5">
                      <div >
                        <h2>Would you like to inform client(s)?</h2>
                        <div className={caseStyle.radioWrapper}>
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
                        <div className={caseStyle.radioWrapper}>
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
                <div className={`${caseStyle.activityFormWrapper} mt-3`}>
                  <div className={caseStyle.documentReviewWrapper}>
                    <h6>John Doe</h6>
                    <div className={caseStyle.timestampWrapper}>
                      <span className={caseStyle.timestamp}>
                        <CalendarIcon color="#898989"/>
                        <span>10-09-2024</span>
                      </span>
                      <span className={caseStyle.timestamp}>
                        <CalendarIcon color="#898989"/>
                        <span>12:41</span>
                      </span>
                    </div>
                  </div>
                  <hr className={caseStyle.horizontalRow}/>
                  <div className="d-flex flex-wrap gap-4">
                  <div className={caseStyle.documentWrapper}>
                    <h2 className="mb-1">Added Attachment</h2>
                    <p className="mb-1">GST APL-02 (2).pdf</p>
                  </div>
                </div>
                </div>
                <div className={`${caseStyle.activityFormWrapper} mt-3`}>
                  <div className={caseStyle.documentReviewWrapper}>
                    <h6>John Doe</h6>
                    <div className={caseStyle.timestampWrapper}>
                      <span className={caseStyle.timestamp}>
                        <CalendarIcon color="#898989"/>
                        <span>10-09-2024</span>
                      </span>
                      <span className={caseStyle.timestamp}>
                        <CalendarIcon color="#898989"/>
                        <span>12:41</span>
                      </span>
                    </div>
                  </div>
                  <hr className={caseStyle.horizontalRow}/>
                  <div className="d-flex flex-wrap gap-4">
                  <div className={caseStyle.documentWrapper}>
                    <h2 className="mb-1">Added Attachment</h2>
                    <p className="mb-1">GST APL-02 (2).pdf</p>
                  </div>
                </div>
                </div>
                <div className={`${caseStyle.activityFormWrapper} mt-3`}>
                  <div className={caseStyle.documentReviewWrapper}>
                    <h6>John Doe</h6>
                    <div className={caseStyle.timestampWrapper}>
                      <span className={caseStyle.timestamp}>
                        <CalendarIcon color="#898989"/>
                        <span>10-09-2024</span>
                      </span>
                      <span className={caseStyle.timestamp}>
                        <CalendarIcon color="#898989"/>
                        <span>12:41</span>
                      </span>
                    </div>
                  </div>
                  <hr className={caseStyle.horizontalRow}/>
                  <div className="d-flex flex-wrap gap-4">
                  <div className={caseStyle.documentWrapper}>
                    <h2 className="mb-1">Added Attachment</h2>
                    <p className="mb-1">GST APL-02 (2).pdf</p>
                  </div>
                  <div className={caseStyle.documentWrapper}>
                    <h2 className="mb-1">Added Attachment</h2>
                    <p className="mb-1">GST APL-02 (2).pdf</p>
                  </div>
                  <div className={caseStyle.documentWrapper}>
                    <h2 className="mb-1">Added Attachment</h2>
                    <p className="mb-1">GST APL-02 (2).pdf</p>
                  </div>
                </div>
                </div>
                <div className={`${caseStyle.activityFormWrapper} mt-3`}>
                  <div className={caseStyle.documentReviewWrapper}>
                    <h6>John Doe</h6>
                    <div className={caseStyle.timestampWrapper}>
                      <span className={caseStyle.timestamp}>
                        <CalendarIcon color="#898989"/>
                        <span>10-09-2024</span>
                      </span>
                      <span className={caseStyle.timestamp}>
                        <CalendarIcon color="#898989"/>
                        <span>17:26</span>
                      </span>
                    </div>
                  </div>
                  <hr className={caseStyle.horizontalRow}/>
                  <div className="d-flex flex-wrap gap-4">
                  <div className={caseStyle.documentWrapper}>
                    <h2 className="mb-1">Added Attachment</h2>
                    <p className="mb-1">GST APL-02 (2).pdf</p>
                  </div>
                </div>
                </div>
              </div>
              <div class="tab-content" id="pills-tabContent">
                <div class="tab-pane fade" id="pills-TeamMembers" role="tabpanel" aria-labelledby="pills-TeamMembers-tab" tabindex="0">
                  <div className={caseStyle.activityFormWrapper}>
                    <div className={caseStyle.documentReviewWrapper}>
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
  );
};

export default App;
