import React, { useState } from "react";
import DataTable from "react-data-table-component";
import "bootstrap/dist/css/bootstrap.min.css";
import "bootstrap/dist/js/bootstrap.bundle.min.js";
import "bootstrap-icons/font/bootstrap-icons.css";

const AddTimesheet = () => {
  const [formData, setFormData] = useState({
    date: "",
    task: "",
    hours: "",
    projectName: "",
    description: "",
    billable: "",
  });
  const [timesheetData, setTimesheetData] = useState([]);
  const [showModal, setShowModal] = useState(false);

  const handleInputChange = (e) => {
    const { name, value } = e.target;
    setFormData({ ...formData, [name]: value });
  };

  const handleSubmit = (e) => {
    e.preventDefault();
    setTimesheetData([...timesheetData, formData]);
    setFormData({
      date: "",
      task: "",
      hours: "",
      projectName: "",
      description: "",
      billable: "",
    });
    setShowModal(false);
  };

  const columns = [
    { name: "Date", selector: (row) => row.date, sortable: true },
    { name: "Task", selector: (row) => row.task, sortable: true },
    { name: "Hours", selector: (row) => row.hours, sortable: true },
    { name: "Project Name", selector: (row) => row.projectName, sortable: true },
    { name: "Description", selector: (row) => row.description, sortable: true },
    { name: "Billable", selector: (row) => row.billable, sortable: true },
  ];

  return (
    <div className="activityFormWrapper container mt-4">
      <button
        className="commonButton btn mb-3"
        onClick={() => setShowModal(true)}
      >
        Add Timesheet
      </button>

      <DataTable
        title="Timesheet Data"
        columns={columns}
        data={timesheetData}
        pagination
      />

      {/* Custom Modal */}
      {showModal && (
        <div
          className="custom-modal-overlay d-flex justify-content-center align-items-center"
          style={{
            position: "fixed",
            top: 0,
            left: 0,
            width: "100%",
            height: "100%",
            backgroundColor: "rgba(0, 0, 0, 0.5)",
            zIndex: 1050,
          }}
        >
          <div
            className="custom-modal-content bg-white p-4 rounded shadow"
            style={{
              width: "90%",
              maxWidth: "500px",
            }}
          >
            <div className="d-flex justify-content-between align-items-center mb-3">
              <h5 className="modal-title">Add Timesheet</h5>
              <button
                type="button"
                className="btn-close"
                onClick={() => setShowModal(false)}
                aria-label="Close"
              ></button>
            </div>
            <form onSubmit={handleSubmit}>
              <div className="mb-3">
                <label className="form-label">Date</label>
                <input
                  type="date"
                  name="date"
                  className="form-control"
                  value={formData.date}
                  onChange={handleInputChange}
                  required
                />
              </div>
              <div className="mb-3">
                <label className="form-label">Task</label>
                <input
                  type="text"
                  name="task"
                  className="form-control"
                  value={formData.task}
                  onChange={handleInputChange}
                  required
                />
              </div>
              <div className="mb-3">
                <label className="form-label">Hours</label>
                <input
                  type="number"
                  name="hours"
                  className="form-control"
                  value={formData.hours}
                  onChange={handleInputChange}
                  required
                />
              </div>
              <div className="mb-3">
                <label className="form-label">Project Name</label>
                <input
                  type="text"
                  name="projectName"
                  className="form-control"
                  value={formData.projectName}
                  onChange={handleInputChange}
                  required
                />
              </div>
              <div className="mb-3">
                <label className="form-label">Description</label>
                <textarea
                  name="description"
                  className="form-control"
                  value={formData.description}
                  onChange={handleInputChange}
                  required
                />
              </div>
              <div className="mb-3">
                <label className="form-label">Billable</label>
                <select
                  name="billable"
                  className="form-control"
                  value={formData.billable}
                  onChange={handleInputChange}
                  required
                >
                  <option value="">Select</option>
                  <option value="Yes">Yes</option>
                  <option value="No">No</option>
                </select>
              </div>
              <div className="d-flex justify-content-end">
                <button
                  type="button"
                  className="btn btn-secondary me-2"
                  onClick={() => setShowModal(false)}
                >
                  Cancel
                </button>
                <button type="submit" className="commonButton btn">
                  Submit
                </button>
              </div>
            </form>
          </div>
        </div>
      )}
    </div>
  );
};

export default AddTimesheet;
