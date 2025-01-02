export const Todo = () =>{
    return(<div
        className={`container-fluid activityFormWrapper`}
      >
        <div className="row">
          <form onSubmit={todoSubmitHandler(todoSubmit)}>
            <div className="col-md-12 ">
              <h5 className={formstyle.commonFormHeading}></h5>
              <div className="card">
                <div className="card-body">
                  <div className="row">
                    <div className="col-md-12">
                      <CustomEditor
                        value={todoEditorValue}
                        onChange={todoEditorHandler}
                      />
                    </div>
                    {todoEditorError && (
                      <span className="text-danger">
                        {todoEditorError}
                      </span>
                    )}
                    <div className="col-md-12 mt-3">
                      <label className={styles.todoLabels}>
                        Please Select Due Date
                      </label>
                      <div className="d-flex align-items-center">
                        <div>
                          <input
                            type="datetime-local"
                            className="form-control"
                            id="startDatetime"
                            {...todoRegister("startDateTime", {
                              required: "This field is required",
                            })}
                          />
                          {todoError?.startDateTime && (
                            <span className="text-danger">
                              {todoError?.startDateTime.message}
                            </span>
                          )}
                        </div>
                        <span
                          className={`p-2 ${styles.dateHeading} `}
                        >
                          TO
                        </span>
                        <div>
                          <input
                            type="datetime-local"
                            className="form-control"
                            id="endDatetime"
                            {...todoRegister("endDateTime", {
                              required: "This field is required",
                            })}
                          />
                          {todoError?.endDateTime && (
                            <span className="text-danger">
                              {todoError?.endDateTime.message}
                            </span>
                          )}
                        </div>
                      </div>
                    </div>
                    <div className="col-md-6 mt-3">
                      <label>Please Select Auto Reminder</label>

                      {/* Button to Add Reminder */}
                      {!showReminder && (
                        <div
                          type="button"
                          className="additionalReminder mt-2"
                          onClick={() => setShowReminder(true)}
                        >
                          <span>
                            <AddIcon color="#FDD106" />{" "}
                            <span className={styles.reminderHeading}>
                              Click Here{" "}
                            </span>{" "}
                            <span
                              className={styles.reminderSecondheading}
                            >
                              to Add Reminder{" "}
                            </span>
                          </span>
                        </div>
                      )}
                      {fields.map((field, index) => (
                        <div className="mt-3" key={field.id}>
                          {showReminder && (
                            <div className="row">
                              <div className="col-md-4">
                                <select
                                  className="form-control form-select"
                                  {...todoRegister(
                                    `reminder.${index}.reminderMode`
                                  )}
                                >
                                  <option value="" hidden>
                                    Please Select
                                  </option>
                                  <option value="email">Email</option>
                                  <option value="whatsapp">
                                    Whatsapp
                                  </option>
                                  <option value="sms">SMS</option>
                                </select>
                              </div>

                              {/* Minutes */}
                              {todoWatch(
                                `reminder.${index}.reminderModeTime`
                              ) === "minutes" && (
                                <div className="col-md-4">
                                  <select
                                    className="form-control form-select"
                                    {...todoRegister(
                                      `reminder.${index}.reminderTime`
                                    )}
                                  >
                                    <option value="" hidden>
                                      Please Select
                                    </option>
                                    {Array.from(
                                      { length: 11 },
                                      (_, idx) => (idx + 1) * 5
                                    ).map((item) => (
                                      <option value={item} key={item}>
                                        {item}
                                      </option>
                                    ))}
                                  </select>
                                </div>
                              )}

                              {/* Hours */}
                              {todoWatch(
                                `reminder.${index}.reminderModeTime`
                              ) === "hours" && (
                                <div className="col-md-4">
                                  <select
                                    className="form-control form-select"
                                    {...todoRegister(
                                      `reminder.${index}.reminderTime`
                                    )}
                                  >
                                    <option value="" hidden>
                                      Please Select
                                    </option>
                                    {Array.from(
                                      { length: 23 },
                                      (_, idx) => idx + 1
                                    ).map((item) => (
                                      <option value={item} key={item}>
                                        {item}
                                      </option>
                                    ))}
                                  </select>
                                </div>
                              )}

                              {/* Days */}
                              {todoWatch(
                                `reminder.${index}.reminderModeTime`
                              ) === "days" && (
                                <div className="col-md-4">
                                  <select
                                    className="form-control form-select"
                                    {...todoRegister(
                                      `reminder.${index}.reminderTime`
                                    )}
                                  >
                                    <option value="" hidden>
                                      Please Select
                                    </option>
                                    {Array.from(
                                      { length: 28 },
                                      (_, idx) => idx + 1
                                    ).map((item) => (
                                      <option value={item} key={item}>
                                        {item}
                                      </option>
                                    ))}
                                  </select>
                                </div>
                              )}

                              {/* Weeks */}
                              {todoWatch(
                                `reminder.${index}.reminderModeTime`
                              ) === "weeks" && (
                                <div className="col-md-4">
                                  <select
                                    className="form-control form-select"
                                    {...todoRegister(
                                      `reminder.${index}.reminderTime`
                                    )}
                                  >
                                    <option value="" hidden>
                                      Please Select
                                    </option>
                                    {Array.from(
                                      { length: 4 },
                                      (_, idx) => idx + 1
                                    ).map((item) => (
                                      <option value={item} key={item}>
                                        {item}
                                      </option>
                                    ))}
                                  </select>
                                </div>
                              )}

                              {/* Reminder Mode Time */}
                              <div className="col-md-4">
                                <select
                                  className="form-control form-select"
                                  {...todoRegister(
                                    `reminder.${index}.reminderModeTime`
                                  )}
                                >
                                  <option value="minutes">
                                    Minute(s)
                                  </option>
                                  <option value="hours">
                                    Hour(s)
                                  </option>
                                  <option value="days">Day(s)</option>
                                  <option value="weeks">
                                    Week(s)
                                  </option>
                                </select>
                              </div>
                            </div>
                          )}

                          {/* Remove Button if Multiple Reminders */}
                          {fields.length > 1 && (
                            <button
                              type="button"
                              className={`btn btn-danger m-3 ms-0 `}
                              onClick={() => remove(index)}
                            >
                              <TrashIcon />
                            </button>
                          )}

                          {/* Button to Append New Reminder */}
                          {showReminder && (
                            <button
                              type="button"
                              className={`btn btn-secondary m-3 ms-0 ${styles.addButton}`}
                              onClick={() =>
                                append({
                                  reminderMode: "",
                                  reminderTime: "",
                                  reminderModeTime: "minutes",
                                })
                              }
                            >
                              Add
                            </button>
                          )}
                        </div>
                      ))}
                    </div>
                    <div
                      className={`mt-0 ${
                        organization &&
                        Array.isArray(organization) &&
                        organization.length > 0
                          ? "col-md-6"
                          : "col-md-12 "
                      }  ${styles.markasPvtbutton}`}
                    >
                      <div className="d-flex align-items-center">
                        <input
                          type="checkbox"
                          className="form-check-input me-2"
                          id="agree"
                          {...todoRegister("markAsPrivate")}
                        />
                        <label htmlFor="agree">
                          <h6
                            className={`py-0 mb-0 ${styles.markpvtHeading}`}
                          >
                            Mark As Private
                          </h6>
                        </label>
                      </div>
                    </div>
                    {/* organizations */}
                    <div className="col-md-12">
                      {/* {organization &&
                          Array.isArray(organization) &&
                          organization?.length > 0 && (
                            <div className="col-md-6 mb-3">
                              <label
                                htmlFor="court"
                                className="form-label"
                              >
                                Organizations
                              </label>
                              <select
                                className="form-controle form-select"
                                {...todoRegister("organization", {
                                  required: "This field is required",
                                })}
                              >
                                <option value="" hidden>
                                  Please Select
                                </option>
                                {organization?.map((item, index) => {
                                  return (
                                    <option
                                      value={item._id}
                                      key={index}
                                    >
                                      {item?.companyName}
                                    </option>
                                  );
                                })}
                              </select>
                              {todoError?.organization && (
                                <span className="text-danger">
                                  {todoError?.organization?.message}
                                </span>
                              )}
                            </div>
                          )} */}
                      {/* <div className="col-md-6 mt-3">
                          <label>Related To</label>
                          <div className="dropdown">
                            <button
                              className={`btn dropdown-toggle text-white w-100 text-start d-flex justify-content-between align-items-center  ${styles.dropDownsection}`}
                              type="button"
                              onClick={() =>
                                setShowDropdown(!showDropdown)
                              }
                            >
                              <span>Please Select</span>
                            </button>

                            {showDropdown && (
                              <div
                                className="dropdown-menu show w-100"
                                style={{ padding: "20px" }}
                              >
                                {cases &&
                                  Array.isArray(cases) &&
                                  cases.length > 0 &&
                                  cases.map((item, index) => {
                                    return (
                                      <div>
                                        <input
                                          type="checkbox"
                                          id={index}
                                          value={item._id}
                                          checked={(
                                            todoWatch(
                                              "relatedToCaseId"
                                            ) || []
                                          ).includes(item._id)}
                                          onChange={() =>
                                            toggleOption(item._id)
                                          }
                                        />
                                        <label
                                          htmlFor={index}
                                          className="ms-2"
                                        >
                                          {item.title}
                                        </label>
                                      </div>
                                    );
                                  })}
                              </div>
                            )}
                          </div>
                        </div> */}
                      <div className="col-md-6 mt-3">
                        <label>Assign To</label>
                        <div className="dropdown" ref={dropdownRef}>
                          <button
                            type="button"
                            className={`btn dropdown-toggle  text-white text-start w-100 d-flex justify-content-between align-items-center ${styles.dropDownsection}`}
                            onClick={toggleDropdown}
                          >
                            {selectedUsers.length > 0
                              ? `${selectedUsers.length} selected`
                              : "Select Team Members"}
                          </button>

                          {isDropdownOpen && (
                            <div
                              className="dropdown-menu show ps-2 w-100"
                              style={{
                                maxHeight: "200px",
                                overflowY: "auto",
                              }}
                            >
                              {organizationUser &&
                                Array.isArray(organizationUser) &&
                                organizationUser.map((item) => (
                                  <div
                                    className="form-check"
                                    key={item._id}
                                  >
                                    <input
                                      type="checkbox"
                                      className="form-check-input"
                                      id={`user-${item._id}`}
                                      value={item._id}
                                      onChange={handleCheckboxChange}
                                      checked={selectedUsers.includes(
                                        item._id
                                      )}
                                    />
                                    <label
                                      htmlFor={`user-${item._id}`}
                                      className="form-check-label"
                                    >
                                      {`${item.firstName} ${item.lastName}`}
                                    </label>
                                  </div>
                                ))}
                            </div>
                          )}
                        </div>
                      </div>
                    </div>

                    <div className="col-md-2 mt-3 d-flex justify-content-center align-items-end">
                      <button
                        className={`btn ${styles.submitButton} `}
                        disabled={loading}
                      >
                        {loading ? "Submiting..." : "Submit"}
                        <RightArrow />
                      </button>
                    </div>
                  </div>
                </div>
          )
}