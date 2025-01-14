import React, { useState } from 'react';
import DataTable from 'react-data-table-component';

const EnhancedFolderDropdown = () => {
  const [selectedProject, setSelectedProject] = useState(null);

  const projects = [
    { 
      name: "Passport Studios", 
      owner: "Arjun Rawat", 
      date: "2023-05-12", 
      title: "Luxury Apartments", 
      description: "A premium residential project with modern amenities." 
    },
    { 
      name: "Gaur Aero Heights", 
      owner: "Akhilesh Negi", 
      date: "2022-11-08", 
      title: "Commercial Towers", 
      description: "State-of-the-art commercial spaces near the airport." 
    },
    { 
      name: "Trecento Residences", 
      owner: "Nitin Dwivedi ", 
      date: "2021-07-21", 
      title: "Exclusive Villas", 
      description: "Luxury villas with private pools and gardens." 
    },
    { 
      name: "Gaur City", 
      owner: "Saurav Kumar", 
      date: "2020-02-14", 
      title: "Integrated Township", 
      description: "A self-sufficient township with residential and commercial spaces." 
    },
  ];

  const handleSelectChange = (event) => {
    const projectName = event.target.value;
    const project = projects.find(p => p.name === projectName);
    setSelectedProject(project);
  };

  const columns = [
    { name: 'Project Owner', selector: row => row.owner, sortable: true },
    { name: 'Project Date', selector: row => row.date, sortable: true },
    { name: 'Project Title', selector: row => row.title, sortable: true },
    { name: 'Description', selector: row => row.description, sortable: false },
  ];

  return (
    <>
      {/* Dropdown Section */}
      <div class="activityFormWrapper">
      <div className="enhanced-folder-dropdown">
        <label htmlFor="project-select">Related To:</label>
        <select 
          id="project-select" 
          className="enhanced-folder-select" 
          onChange={handleSelectChange}
        >
          <option value="">Please Select</option>
          {projects.map((project, index) => (
            <option key={index} value={project.name}>
              {project.name}
            </option>
          ))}
        </select>
      </div>

      {/* DataTable Section */}
      {selectedProject && (
        <div className="enhanced-folder-datatable" style={{ marginTop: '20px' }}>
          <DataTable
            columns={columns}
            data={[selectedProject]} // Pass the selected project as the only row
            pagination={false}
            highlightOnHover
          />
        </div>
      )}
      </div>
    </>
  );
};

export default EnhancedFolderDropdown;
