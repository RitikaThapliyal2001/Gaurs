import React, { useEffect, useState } from "react";

const LiferayFoldersDocuments = () => {
  const [folders, setFolders] = useState([]);
  const [subfolders, setSubfolders] = useState([]);
  const [documents, setDocuments] = useState([]);
  const [selectedFolder, setSelectedFolder] = useState(null);
  const [selectedSubfolder, setSelectedSubfolder] = useState(null);
  const [error, setError] = useState(null);

  const headers = {
    Authorization: "Basic " + btoa("admin@gaurs.giksindia.com:Giks@2024"),
    "Content-Type": "application/json",
    Accept: "application/json",
  };

  const extractVersion = (contentUrl) => {
    try {
      const urlParams = new URLSearchParams(contentUrl.split('?')[1]);
      return urlParams.get('version') || "No version available"; // Extract version from the URL query
    } catch (e) {
      return "No version available"; // Return fallback in case of any error
    }
  };

  // Fetch folders on component mount
  useEffect(() => {
    const fetchFolders = async () => {
      try {
        const response = await fetch(
          "/o/headless-delivery/v1.0/document-folders/44054/document-folders",
          { method: "GET", headers }
        );
        if (!response.ok) throw new Error(`HTTP error! status: ${response.status}`);
        const data = await response.json();
        setFolders(data.items || []);
      } catch (err) {
        setError(err.message);
      }
    };

    fetchFolders();
  }, []);

  // Fetch subfolders when folder changes
  const fetchSubfolders = async (folderId) => {
    try {
      const response = await fetch(
        `/o/headless-delivery/v1.0/document-folders/${folderId}/document-folders`,
        { method: "GET", headers }
      );
      if (!response.ok) throw new Error(`HTTP error! status: ${response.status}`);
      const data = await response.json();
      setSubfolders(data.items || []);
    } catch (err) {
      setError(err.message);
    }
  };

  // Fetch documents when subfolder changes
  const fetchDocuments = async (subfolderId) => {
    try {
      const response = await fetch(
        `/o/headless-delivery/v1.0/document-folders/${subfolderId}/documents`,
        { method: "GET", headers }
      );
      if (!response.ok) throw new Error(`HTTP error! status: ${response.status}`);
      const data = await response.json();
      setDocuments(data.items || []);
    } catch (err) {
      setError(err.message);
    }
  };

  const handleFolderChange = (event) => {
    const folderId = event.target.value;
    setSelectedFolder(folderId);
    setSubfolders([]);
    setDocuments([]);
    if (folderId) fetchSubfolders(folderId);
  };

  const handleSubfolderChange = (event) => {
    const subfolderId = event.target.value;
    setSelectedSubfolder(subfolderId);
    setDocuments([]);
    if (subfolderId) fetchDocuments(subfolderId);
  };

  if (error) return <p>Error: {error}</p>;

  return (
    <div className="outer-side-drop">
      <div className="enhanced-select-container">
  <div className="enhanced-folder-dropdown">
    <label>Folder:</label>
    <select
      className="enhanced-folder-select"
      value={selectedFolder || ""}
      onChange={handleFolderChange}
    >
      <option value="">Select Folder</option>
      {folders.map((folder) => (
        <option key={folder.id} value={folder.id}>
          {folder.name}
        </option>
      ))}
    </select>
  </div>

  <div className="enhanced-subfolder-dropdown">
    <label>Subfolder:</label>
    <select
      className="enhanced-subfolder-select"
      value={selectedSubfolder || ""}
      onChange={handleSubfolderChange}
      disabled={!subfolders.length}
    >
      <option value="">Select Subfolder</option>
      {subfolders.map((subfolder) => (
        <option key={subfolder.id} value={subfolder.id}>
          {subfolder.name}
        </option>
      ))}
    </select>
  </div>
</div>



      <div>
        <h4>Documents</h4>
        {documents.length > 0 ? (
          <table className="table table-striped table-hover table-bordered documents-table">
            <thead className="table-dark">
              <tr>
                <th scope="col">S. No</th>
                <th scope="col">Document Name</th>
                <th scope="col">Document Version</th>
                <th scope="col">Creator Name</th>
                <th scope="col">Created Date</th>
                <th scope="col">Modified Date</th>
                <th scope="col">Document Link</th>
              </tr>
            </thead>
            <tbody>
              {documents.map((doc, index) => (
                <tr key={doc.id}>
                  <td>{index + 1}</td>
                  <td>{doc.title || "Untitled Document"}</td>
                  <td>{doc.version || extractVersion(doc.contentUrl)}</td>
                  <td>{doc.creator
                    ? `${doc.creator.givenName} ${doc.creator.familyName}`
                    : "Unknown"}</td>
                  <td>{new Date(doc.dateCreated).toLocaleDateString() || "N/A"}</td>
                  <td>{new Date(doc.dateModified).toLocaleDateString() || "N/A"}</td>
                  <td>
                    <button
                      type="button"
                      className="view-here btn btn-primary"
                      onClick={() => window.open(`https://gaurs.giksindia.com${doc.contentUrl}`, "_blank")}
                    >
                      <svg
                        xmlns="http://www.w3.org/2000/svg"
                        width="20"
                        height="20"
                        viewBox="0 0 20 20"
                        fill="none"
                      >
                        <path
                          d="M2.01677 10.5937C1.90328 10.414 1.84654 10.3241 1.81477 10.1855C1.79091 10.0814 1.79091 9.91727 1.81477 9.81317C1.84654 9.67458 1.90328 9.58473 2.01677 9.40503C2.95461 7.92005 5.74617 4.16602 10.0003 4.16602C14.2545 4.16602 17.0461 7.92005 17.9839 9.40503C18.0974 9.58473 18.1541 9.67458 18.1859 9.81317C18.2098 9.91727 18.2098 10.0814 18.1859 10.1855C18.1541 10.3241 18.0974 10.414 17.9839 10.5937C17.0461 12.0786 14.2545 15.8327 10.0003 15.8327C5.74617 15.8327 2.95461 12.0786 2.01677 10.5937Z"
                          stroke="#151B32"
                          strokeWidth="1.5"
                          strokeLinecap="round"
                          strokeLinejoin="round"
                        ></path>
                        <path
                          d="M10.0003 12.4993C11.381 12.4993 12.5003 11.3801 12.5003 9.99935C12.5003 8.61864 11.381 7.49935 10.0003 7.49935C8.61962 7.49935 7.50034 8.61864 7.50034 9.99935C7.50034 11.3801 8.61962 12.4993 10.0003 12.4993Z"
                          stroke="#151B32"
                          strokeWidth="1.5"
                          strokeLinecap="round"
                          strokeLinejoin="round"
                        ></path>
                      </svg>
                      View
                    </button>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        ) : (
          <p>No documents found.</p>
        )}
      </div>
    </div>
  );
};

export default LiferayFoldersDocuments;
