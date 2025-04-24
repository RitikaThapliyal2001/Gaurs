// Ensure compatibility with your original logic and layout
import React, { useEffect, useState } from "react";
import DataTable from 'react-data-table-component';
import DataTableExtensions from 'react-data-table-component-extensions';
import 'react-data-table-component-extensions/dist/index.css';

 const LiferayFoldersDocuments = () => {
  let disabledStyle = {
    opacity: 0.4,
    pointerEvents: 'none',
    cursor: 'default'
  };  
  const [folders, setFolders] = useState([]);
  const [subfolders, setSubfolders] = useState([]);
  const [documents, setDocuments] = useState([]);
  const [selectedFolder, setSelectedFolder] = useState(null);
  const [selectedSubfolder, setSelectedSubfolder] = useState(null);
  const [error, setError] = useState(null);
  const [documentHistory, setDocumentHistory] = useState([]);
  const [showHistoryModal, setShowHistoryModal] = useState(false);
  const [showEditModal, setShowEditModal] = useState(false);
  const [selectedFile, setSelectedFile] = useState(null);
  const [docId, setDocId] = useState(null);
  const [editDocFolderId, setEditDocFolderId] = useState(null);
  


  const [selectedDocument, setSelectedDocument] = useState(null); // For popup
  const [comments, setComments] = useState([]); // Comments for the selected document
  const [newComment, setNewComment] = useState(""); // New comment input
  const [replyCommentId, setReplyCommentId] = useState(null); // Track comment being replied to
  const [replyText, setReplyText] = useState(""); // Track reply input

  const headers = {
    "Content-Type": "application/json",
    'x-csrf-token': Liferay.authToken,
    Accept: "application/json",
  };
  const extractVersion = (contentUrl) => {
    try {
      const urlParams = new URLSearchParams(contentUrl.split("?")[1]);
      return urlParams.get("version") || "No version available"; // Extract version from the URL query
    } catch (e) {
      return "No version available"; // Return fallback in case of any error
    }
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
      console.log("Fetching data for projectTitle:", projectTitle, "projectCategory:", projectCategory);
      
      
       const externalRes = await fetch("https://gaurs.giksindia.com/o/c/projectcreations/?page=1&pageSize=100", {
          method: "GET",
          headers: {
            Authorization: "Basic " + btoa("admin@gaurs.giksindia.com:Giks@123"),
            "Content-Type": "application/json",
            Accept: "application/json",
          },
        });

     
      const externalUsersData = await externalRes.json();
      const externalUsers = externalUsersData.items || [];

      console.log("Parsed external users for document:", externalUsers);
     
		const filteredUsers = externalUsers.filter((user) => {
		  return (
		    user.projectTitle?.toLowerCase().includes(projectTitle?.toLowerCase()) &&
		    user.projectCategory?.toLowerCase().includes(projectCategory?.toLowerCase())
		  );
		});



      console.log("Filtered project folderid data", filteredUsers);

      if (filteredUsers.length === 0) {
        console.log("No matching project folder ID found");
        return;
      }

      const fetchFolders = async () => {
        try {
          const response = await fetch(
            `/o/headless-delivery/v1.0/document-folders/${filteredUsers[0].projectFolderId}/document-folders?sort=name`,
            { method: "GET", headers }
          );
          if (!response.ok) throw new Error(`HTTP error! status: ${response.status}`);
          const data = await response.json();
          console.log("dattttta",data);
          setFolders(data.items || []);
        } catch (err) {
          setError(err.message);
        }
      };

      fetchFolders();
    } catch (err) {
      console.error("Error in fetchData:", err.message);
    }
  };

  fetchData();
}, []);


  const fetchSubfolders = async (folderId) => {
  console.log("inside sub folder fetch");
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

 const fetchDocuments = async (subfolderId) => {
  console.log("📂 [1] Starting fetchDocuments for subfolder:", subfolderId);

  try {
    // Step 1: Get current user info
    console.log("👤 [2] Fetching current user info...");
    const userRes = await fetch(`/o/headless-admin-user/v1.0/my-user-account`, { headers });
    const userData = await userRes.json();
    const currentUserId = userData.id;
    const userRoles = userData.roleBriefs.map((role) => role.name);
    const isGaurAdmin = userRoles.includes("Gaur Admin");
    console.log("✅ [2.1] Current user ID:", currentUserId);
    console.log("🛡️ [2.2] Current user roles:", userRoles);
    console.log("🔐 [2.3] Is Gaur Admin:", isGaurAdmin);

    // Step 2: Fetch approved documents
    console.log("📄 [3] Fetching approved documents in folder...");
    const approvedRes = await fetch(
      `/o/headless-delivery/v1.0/document-folders/${subfolderId}/documents?pageSize=1000`,
      { method: "GET", headers }
    );
    if (!approvedRes.ok) throw new Error(`HTTP error! status: ${approvedRes.status}`);
    let approvedDocuments = (await approvedRes.json()).items || [];
    console.log(`✅ [3.1] Approved documents fetched: ${approvedDocuments.length}`);

    // Step 3: Fetch pending documents via custom API
    console.log("⏳ [4] Fetching pending documents from custom API...");
    const pendingRes = await fetch(
      `https://gaurs.giksindia.com/o/com.gaurs.pending-document.remote.service/v1.0/pending-documents?folderId=${subfolderId}&pageSize=1000`,
      { headers }
    );

    let pendingDocuments = [];
    if (pendingRes.ok) {
      const pendingData = await pendingRes.json();
      pendingDocuments = pendingData.items || [];
      console.log(`✅ [4.1] Pending documents fetched: ${pendingDocuments.length}`);
    } else {
      console.warn(`⚠️ [4.2] Failed to fetch pending documents: ${pendingRes.status}`);
    }

    // Step 4.1: Filter pending docs if uploaded by user OR if user is Gaur Admin
    const filteredPendingDocs = pendingDocuments.filter(
      (doc) => doc.uploaderId === currentUserId || isGaurAdmin
    );
    console.log(`📌 [4.3] Pending docs after filtering (uploader or Gaur Admin): ${filteredPendingDocs.length}`);

    // Step 5: Combine documents
    const allDocuments = [...approvedDocuments, ...filteredPendingDocs];
    console.log("📋 [5] Final document list to set in state:", allDocuments.length);

    setDocuments(allDocuments);
  } catch (err) {
    console.error("🔥 [ERROR] Failed to fetch documents:", err);
    setError(err.message);
  }
};


  
  const uploadFileTofolder = async (folderId, formData) => {
  try {
  console.log("----inside api of fileupload");
    const response = await fetch(
      `/o/headless-delivery/v1.0/document-folders/${folderId}/documents`,
      {
        method: "POST",
       headers: {
           "x-csrf-token": Liferay.authToken,
        },
       
        body: formData,
      }
    );

    if (!response.ok) {
     Liferay.Util.openToast({
	      message: 'An error occurred while uploading.',
	      type: 'danger',
	    });
    throw new Error(`Upload failed: ${response.statusText}`);
    }

    const result = await response.json();
	 Liferay.Util.openToast({
		  message: 'Document uploaded successfully',
		  type: 'success',
	  });
    // Refresh documents after successful upload
    fetchDocuments(folderId);
  } catch (err) {
     Liferay.Util.openToast({
	      message: 'An error occurred while uploading.',
	      type: 'danger',
	    });
    console.error("Error uploading document:", err);
    setError(err.message);
  }
};


  const fetchComments = async (documentId) => {
    try {
      const response = await fetch(
        `/o/headless-delivery/v1.0/documents/${documentId}/comments`,
        { method: "GET", headers }
      );
      if (!response.ok) throw new Error(`HTTP error! status: ${response.status}`);
      const data = await response.json();

      const fetchNestedComments = async (comment) => {
        const replyResponse = await fetch(
          `/o/headless-delivery/v1.0/comments/${comment.id}/comments`,
          { method: "GET", headers }
        );
        if (!replyResponse.ok) throw new Error(`HTTP error! status: ${replyResponse.status}`);
        const replyData = await replyResponse.json();

        const nestedReplies = await Promise.all(
          replyData.items.map(fetchNestedComments)
        );

        return {
          ...comment,
          replies: replyData.items.map((reply, index) => ({
            ...reply,
            replies: nestedReplies[index] ? nestedReplies[index].replies : [],
          })),
        };
      };

      const commentsWithNestedReplies = await Promise.all(
        data.items.map(fetchNestedComments)
      );
      setComments(commentsWithNestedReplies);
    } catch (err) {
      setError(err.message);
    }
  };

  const postComment = async (documentId) => {
    if (!newComment.trim()) return;
    try {
      const response = await fetch(
        `/o/headless-delivery/v1.0/documents/${documentId}/comments`,
        {
          method: "POST",
          headers,
          body: JSON.stringify({ text: newComment }),
        }
      );
      if (!response.ok) throw new Error(`HTTP error! status: ${response.status}`);
      fetchComments(documentId);
      setNewComment("");
    } catch (err) {
      setError(err.message);
    }
  };

    // Post a reply to a comment
    const postReply = async (parentCommentId) => {
      if (!replyText.trim()) return;
      try {
        const response = await fetch(
          `/o/headless-delivery/v1.0/comments/${parentCommentId}/comments`,
          {
            method: "POST",
            headers,
            body: JSON.stringify({ text: replyText }),
          }
        );
        if (!response.ok) throw new Error(`HTTP error! status: ${response.status}`);
        const newReply = await response.json();
    
        // Add the new reply dynamically
        const updateNestedReplies = (comments) => {
          return comments.map((comment) => {
            if (comment.id === parentCommentId) {
              return {
                ...comment,
                replies: [...(comment.replies || []), newReply],
              };
            }
            if (comment.replies && comment.replies.length > 0) {
              return {
                ...comment,
                replies: updateNestedReplies(comment.replies),
              };
            }
            return comment;
          });
        };
    
        setComments((prevComments) => updateNestedReplies(prevComments));
        setReplyCommentId(null);
        setReplyText("");
      } catch (err) {
        setError(err.message);
      }
    };

  const handleFolderChange = (event) => {
    console.log("inside folder change");
    const folderId = event.target.value;
    console.log("--folderId",folderId);
    setSelectedFolder(folderId);
    setSubfolders([]);
    setDocuments([]);
    if (folderId) fetchDocuments(folderId);
  };

  const handleSubfolderChange = (event) => {
    const subfolderId = event.target.value;
    setSelectedSubfolder(subfolderId);
    setDocuments([]);
    if (subfolderId) fetchDocuments(subfolderId);
  };
  
  const [isSubmitEnabled, setIsSubmitEnabled] = useState(false);
  const [fileCount, setFileCount] = useState(0);
  const [selectedFiles, setSelectedFiles] = useState([]);

  const enableSubmitButton = (event) => {
    const files = event.target.files;
    if (files.length > 0) {
      setSelectedFiles(Array.from(files));
      setIsSubmitEnabled(true); // Enable submit button
      setFileCount(files.length); // Set file count
    } else {
      setSelectedFiles([]); 
      setIsSubmitEnabled(false);
      setFileCount(0);
    }
  };
  

const handleFileUpload = async () => {
  console.log("inside handleFileUpload");

  if (selectedFiles.length > 0 && selectedFolder) {
    for (const file of selectedFiles) {
      console.log("Uploading:", file.name);

      const formData = new FormData();
      formData.append("file", file);
      formData.append("description", file.name);
      formData.append("title", file.name);

      await uploadFileTofolder(selectedFolder, formData);
    }

    // reset UI
    setSelectedFiles([]);
    setFileCount(0);
    setIsSubmitEnabled(false);
  } else {
    console.warn("No files selected or folder not selected.");
  }
};


  const handleViewDocument = (doc) => {
    setSelectedDocument(doc);
    fetchComments(doc.id);
  };

  const closePopup = () => {
    setSelectedDocument(null);
    setComments([]);
  };

  const handleEditDocument = (doc) => {
    console.log('Editing document:', doc);
     setDocId(doc.id);
     setEditDocFolderId(doc.documentFolderId);
     setShowEditModal(true);
     
  };
  
  const handleFileSelect = (e) => {
  const file = e.target.files[0];
  console.log("file",file)
  if (file) {
    setSelectedFile(file);
    setIsSubmitEnabled(true);
  }
};

const handleSubmitEdit = async () => {
  if (!selectedFile || !docId) return;

console.log("-handleSubmitEdit");
  const formData = new FormData();
  formData.append('file', selectedFile);

  try {
    const response = await fetch(
      `/o/headless-delivery/v1.0/documents/${docId}`,
      {
        method: "PUT",
       headers: {
           "x-csrf-token": Liferay.authToken,
        },
       
        body: formData,
      }
    );

    if (response.ok) {
     Liferay.Util.openToast({
	  message: 'Document updated successfully',
	  type: 'success',
  });
      
       await fetchDocuments(editDocFolderId);
       setShowEditModal(false);
       setSelectedFile(null);
       setIsSubmitEnabled(false);
       setDocId(null);
       setEditDocFolderId(null);
    } else {
       Liferay.Util.openToast({
	      message: 'An error occurred while uploading.',
	      type: 'danger',
	    });
    }
  } catch (error) {
    console.error('Upload error:', error);
    Liferay.Util.openToast({
      message: 'An error occurred while uploading.',
      type: 'danger',
    });
  }
};

  
  const handleViewHistory = async (doc) => {
    try {
      const response = await fetch(
        `https://gaurs.giksindia.com/api/jsonws/dlfileversion/get-file-versions/file-entry-id/${doc.id}/status/-1`,
        { method: 'GET', headers }
      );
  
      if (!response.ok) {
        throw new Error(`Failed to fetch history: ${response.statusText}`);
      }
  
      const historyData = await response.json();
      
      console.log("historyData",historyData);
      setDocumentHistory(historyData);  // Store history data
      setShowHistoryModal(true);  // Open modal
    } catch (error) {
      console.error('Error fetching document history:', error);
    }
  };
  
  const isPreviewable = (fileName) => {
  const previewableExtensions = ['pdf', 'doc', 'docx', 'xls', 'xlsx', 'ppt', 'pptx'];
  const ext = fileName?.split('.').pop()?.toLowerCase();
  return previewableExtensions.includes(ext);
};

  
  
  const handleEditDownload = (doc) => {
    const domainName = "https://gaurs.giksindia.com/"; // Replace with your actual domain or base URL
  
    if (doc.contentUrl) {
      // Build the full URL
      const fullUrl = doc.contentUrl;
      
      const link = document.createElement("a");
      link.href = fullUrl;
      link.download = doc.originalFileName || "document"; // Use the document title or a fallback name
      document.body.appendChild(link);
      link.click();
      document.body.removeChild(link);
  
      console.log(`Downloading document: ${fullUrl}`);
    } else {
      console.log("Download URL is not available for this document.");
    }
  };
  
  

 // Render comments recursively with Reply functionality
 const renderComments = (comments) => {
  return comments.map((comment) => (
    <li key={comment.id} className="comment-item">
      <div className="comment-content">
        <div className="comment-header">
          <strong className="comment-author">
            {comment.creator.givenName} {comment.creator.familyName}
          </strong>
          <span className="comment-time">Just now</span>
        </div>
        <p className="comment-text">
          {comment.text.replace(/<\/?[^>]+(>|$)/g, "")}
        </p>
        <button
          className="reply-btn"
          onClick={() => {
            setReplyCommentId(comment.id);
            setReplyText("");
          }}
        >
          Reply
        </button>
      </div>

      {replyCommentId === comment.id && (
        <div className="reply-box">
          <textarea
            className="reply-textarea"
            value={replyText}
            onChange={(e) => setReplyText(e.target.value)}
            placeholder="Write your reply..."
          />
          <button className="post-reply-btn" onClick={() => postReply(comment.id)}>
            Post Reply
          </button>
        </div>
      )}

      {comment.replies && comment.replies.length > 0 && (
        <ul className="comment-replies">
          {renderComments(comment.replies)}
        </ul>
      )}
    </li>
  ));
};


  if (error) return <p>Error: {error}</p>;

  
  return (
    <div className="outer-side-drop">
       <h5>Total Document Entries -{documents.length}</h5>
      <div className="enhanced-select-container">
        <div className="enhanced-folder-dropdown">
          <label>Folder:</label>
          <select
            className="enhanced-folder-select"
            value={selectedFolder || ""}
            onChange={handleFolderChange}
          >
            <option value="" selected disabled>Select Folder</option>
            {folders.map((folder) => (
              <option key={folder.id} value={folder.id}>
                {folder.name}
              </option>
            ))}
          </select>
        </div>

{/* 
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
 */}
 
 <div className="enhanced-file-upload">
  <label>Upload File:</label>
  {/* <input
    type="file"
    className="enhanced-file-input"
    onChange={handleFileUpload}
    disabled={!selectedFolder}
  /> */}
  <div className="right"> 
    <input
      type="file"
      classNameName="enhanced-file-input"
      disabled={!selectedFolder}
      onChange={enableSubmitButton}
      id="docUpload" hidden multiple
    />
    <label className="custom-upload" for="docUpload" style={selectedFolder ? {} : disabledStyle}> 
      <span> 
        <svg className="mr-2" width="14" height="17" viewBox="0 0 14 17" fill="none" xmlns="http://www.w3.org/2000/svg"> 
          <path d="M5 13H9C9.55 13 10 12.55 10 12V6.99997H11.59C12.48 6.99997 12.93 5.91997 12.3 5.28997L7.71 0.699971C7.32 0.309971 6.69 0.309971 6.3 0.699971L1.71 5.28997C1.08 5.91997 1.52 6.99997 2.41 6.99997H4V12C4 12.55 4.45 13 5 13ZM1 15H13C13.55 15 14 15.45 14 16C14 16.55 13.55 17 13 17H1C0.45 17 0 16.55 0 16C0 15.45 0.45 15 1 15Z" fill="#333"></path> 
        </svg>Upload  
      </span>
      <span class="file-length">{fileCount > 0 ? `${fileCount} file${fileCount > 1 ? 's'  : ''} uploaded` : ''}</span>
    </label> 
  </div>
</div>
<div className="submit-btn-box">
  <button className="submit-btn" onClick={handleFileUpload} style={!isSubmitEnabled ? disabledStyle :{}}>Submit</button>
</div>

      </div>

      <div>
  {documents.length > 0 ? (
    <DataTableExtensions
      columns={[
        {
          name: 'S. No',
          selector: (row, index) => index + 1,
          sortable: true,
        },
        {
          name: 'Document Name',
          selector: (row) => row.fileName || 'Untitled Document',
          sortable: true,
          fixed: true,
        },
        {
          name: 'Document Version',
          selector: (row) => row.version || extractVersion(row.contentUrl),
          sortable: true,
          fixed: true,
        },
        {
		  name: 'Document Status',
		  selector: (row) => row.status || 'Approved',
		  sortable: true,
		},
        {
		  name: 'Creator Name',
		  selector: (row) => {
		    if (row.creator) {
		      return `${row.creator.givenName} ${row.creator.familyName}`;
		    } else if (row.uploaderName) {
		      return row.uploaderName;
		    } else {
		      return 'Not Available';
		    }
		  },
		  sortable: true,
       },
        
        {
          name: 'Created Date',
          selector: (row) =>
            new Date(row.dateCreated).toLocaleDateString() || 'N/A',
          sortable: true,
        },
        {
          name: 'Modified Date',
          selector: (row) =>
            new Date(row.dateModified).toLocaleDateString() || 'N/A',
          sortable: true,
        },
        {
          name: 'Action',
          style: {
            flexGrow: '1',
            },
          cell: (row) => (
            <div style={{ display: 'flex'}}>
                    <button
        type="button"
        className="view-here"
        onClick={() => handleViewDocument(row)}
        data-bs-toggle="modal"
        data-bs-target="#documentModal"
      >
        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 20 20" fill="none">
          <path d="M2.01677 10.5937C1.90328 10.414 1.84654 10.3241 1.81477 10.1855C1.79091 10.0814 1.79091 9.91727 1.81477 9.81317C1.84654 9.67458 1.90328 9.58473 2.01677 9.40503C2.95461 7.92005 5.74617 4.16602 10.0003 4.16602C14.2545 4.16602 17.0461 7.92005 17.9839 9.40503C18.0974 9.58473 18.1541 9.67458 18.1859 9.81317C18.2098 9.91727 18.2098 10.0814 18.1859 10.1855C18.1541 10.3241 18.0974 10.414 17.9839 10.5937C17.0461 12.0786 14.2545 15.8327 10.0003 15.8327C5.74617 15.8327 2.95461 12.0786 2.01677 10.5937Z" stroke="#151B32" strokeWidth="1.5" strokeLinecap="round" strokeLinejoin="round"></path>
          <path d="M10.0003 12.4993C11.381 12.4993 12.5003 11.3801 12.5003 9.99935C12.5003 8.61864 11.381 7.49935 10.0003 7.49935C8.61962 7.49935 7.50034 8.61864 7.50034 9.99935C7.50034 11.3801 8.61962 12.4993 10.0003 12.4993Z" stroke="#151B32" strokeWidth="1.5" strokeLinecap="round" strokeLinejoin="round"></path>
        </svg>
      </button>

              {/* Edit Button Placeholder */}
              <button
                type="button"
                className="view-here"
                onClick={() => handleEditDocument(row)}
              >
                {/* Add Edit SVG Here */}
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 30 30" width="20" height="20">    <path d="M 22.828125 3 C 22.316375 3 21.804562 3.1954375 21.414062 3.5859375 L 19 6 L 24 11 L 26.414062 8.5859375 C 27.195062 7.8049375 27.195062 6.5388125 26.414062 5.7578125 L 24.242188 3.5859375 C 23.851688 3.1954375 23.339875 3 22.828125 3 z M 17 8 L 5.2597656 19.740234 C 5.2597656 19.740234 6.1775313 19.658 6.5195312 20 C 6.8615312 20.342 6.58 22.58 7 23 C 7.42 23.42 9.6438906 23.124359 9.9628906 23.443359 C 10.281891 23.762359 10.259766 24.740234 10.259766 24.740234 L 22 13 L 17 8 z M 4 23 L 3.0566406 25.671875 A 1 1 0 0 0 3 26 A 1 1 0 0 0 4 27 A 1 1 0 0 0 4.328125 26.943359 A 1 1 0 0 0 4.3378906 26.939453 L 4.3632812 26.931641 A 1 1 0 0 0 4.3691406 26.927734 L 7 26 L 5.5 24.5 L 4 23 z"/></svg>
              </button>
              {/* download Button Placeholder */}
              <button
                type="button"
                className="view-here"
                onClick={() => handleEditDownload(row)}
              >
                {/* Add Downlaod SVG Here */}
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512" width="20" height="20"><path d="M255.13,385.54a15,15,0,0,1-11.14-5L103.67,224.93a15,15,0,0,1,11.14-25H171V63a15,15,0,0,1,15-15H324.3a15,15,0,0,1,15,15V199.89h56.16a15,15,0,0,1,11.14,25L266.27,380.58A15,15,0,0,1,255.13,385.54ZM148.53,229.89l106.6,118.25L361.74,229.89H324.3a15,15,0,0,1-15-15V78H201V214.89a15,15,0,0,1-15,15Z"/><path d="M390.84,450H119.43a65.37,65.37,0,0,1-65.3-65.29V346.54a15,15,0,0,1,30,0v38.17A35.34,35.34,0,0,0,119.43,420H390.84a35.33,35.33,0,0,0,35.29-35.29V346.54a15,15,0,0,1,30,0v38.17A65.37,65.37,0,0,1,390.84,450Z"/></svg>
              </button>

              {/* View History Button Placeholder */}
              <button
                type="button"
                className="view-here"
                onClick={() => handleViewHistory(row)}
              >
                {/* Add View History SVG Here */}
                <svg xmlns="http://www.w3.org/2000/svg" fill="none" height="20" viewBox="0 0 20 20" width="20"><path d="M3.50004 1.99609L3.58992 2.00415C3.79401 2.04119 3.95494 2.20213 3.99199 2.40622L4.00004 2.49609L3.99938 4.70762C5.16432 3.38448 6.74848 2.46588 8.54216 2.13344C12.8865 1.32827 17.0609 4.1973 17.8661 8.54159C18.6712 12.8859 15.8022 17.0603 11.4579 17.8655C7.11362 18.6707 2.93909 15.8017 2.13392 11.4574C2.04721 10.9895 1.97637 10.1379 2.00418 9.47828C2.01582 9.20238 2.24891 8.98816 2.5248 8.99979C2.8007 9.01142 3.01493 9.24451 3.0033 9.52041C2.97884 10.1003 3.0435 10.8776 3.11718 11.2751C3.82169 15.0764 7.47442 17.5868 11.2757 16.8823C15.0769 16.1777 17.5873 12.5251 16.8828 8.72383C16.1783 4.92257 12.5256 2.41217 8.72439 3.11669C6.88523 3.45756 5.29914 4.50146 4.25844 5.99497L7.49998 5.99609L7.58986 6.00415C7.8231 6.04649 7.99998 6.25063 7.99998 6.49609C7.99998 6.74155 7.8231 6.9457 7.58986 6.98804L7.49998 6.99609H3.50004L3.41017 6.98804C3.20607 6.95099 3.04514 6.79006 3.0081 6.58597L3.00004 6.49609V2.49609L3.0081 2.40622C3.04514 2.20213 3.20607 2.04119 3.41017 2.00415L3.50004 1.99609ZM9.50004 5.99609L9.58992 6.00415C9.79401 6.04119 9.95494 6.20213 9.99199 6.40622L10 6.49609V10.4995H12L12.0899 10.5075C12.3232 10.5499 12.5 10.754 12.5 10.9995C12.5 11.2449 12.3232 11.4491 12.0899 11.4914L12 11.4995H9.50004L9.41017 11.4914C9.20607 11.4544 9.04514 11.2934 9.0081 11.0894L9.00004 10.9995V6.49609L9.0081 6.40622C9.04514 6.20213 9.20607 6.04119 9.41017 6.00415L9.50004 5.99609Z" fill="#212121"/></svg>
              </button>
            </div>
          ),
          ignoreRowClick: true,
          allowOverflow: true,
          button: true,
        },
      ]}
      data={documents}
    >
      <DataTable
        noHeader
        pagination
        highlightOnHover
        striped
      />
    </DataTableExtensions>
  ) : (
    <p>No documents found.</p>
  )}
</div>

{/*     Edit Document Model         */}

{showEditModal && (
  <div className="history-modal-overlay">
    <div className="history-modal">
      {/* Header */}
      <div className="history-modal-header">
        <h3>✏️ Edit Document</h3>
        <button className="history-close-btn" onClick={() => setShowEditModal(false)}>×</button>
      </div>

      {/* Modal Body */}
      <div className="history-modal-body">
        <div className="enhanced-file-upload">
          <label>Upload New Version:</label>
          <div className="right">
            <input
              type="file"
              className="enhanced-file-input"
              disabled={!selectedFolder}
              onChange={handleFileSelect}
              id="editDocUpload"
              hidden
              multiple={false}
            />
            <label
              className="custom-upload"
              htmlFor="editDocUpload"
              style={selectedFolder ? {} : disabledStyle}
            >
              <span>
                <svg className="mr-2" width="14" height="17" viewBox="0 0 14 17" fill="none" xmlns="http://www.w3.org/2000/svg">
                  <path d="M5 13H9C9.55 13 10 12.55 10 12V6.99997H11.59C12.48 6.99997 12.93 5.91997 12.3 5.28997L7.71 0.699971C7.32 0.309971 6.69 0.309971 6.3 0.699971L1.71 5.28997C1.08 5.91997 1.52 6.99997 2.41 6.99997H4V12C4 12.55 4.45 13 5 13ZM1 15H13C13.55 15 14 15.45 14 16C14 16.55 13.55 17 13 17H1C0.45 17 0 16.55 0 16C0 15.45 0.45 15 1 15Z" fill="#333" />
                </svg>
                Upload
              </span>
              <span className="file-length">
                {selectedFile ? `${selectedFile.name} selected` : ''}
              </span>
            </label>
          </div>
        </div>
      </div>

      {/* Footer */}
      <div className="history-modal-footer">
        <button
          className="submit-btn"
          onClick={handleSubmitEdit}
          style={!isSubmitEnabled ? disabledStyle : {}}
        >
          Submit
        </button>
        <button className="history-close-btn-footer" onClick={() => setShowEditModal(false)}>Cancel</button>
      </div>
    </div>
  </div>
)}



      {/* Bootstrap Modal */}
<div
  className="modal fade"
  id="documentModal"
  tabIndex="-1"
  aria-labelledby="documentModalLabel"
  aria-hidden="true"
>
  <div className="modal-dialog modal-lg">
    <div className="modal-content">
      <div className="modal-header">
        <h5 className="modal-title" id="documentModalLabel">
          {selectedDocument?.title || 'Document Viewer'}
        </h5>
        <button
          type="button"
          className="btn-close"
          data-bs-dismiss="modal"
          aria-label="Close"
        ></button>
      </div>
      <div className="modal-body">
      {console.log("Document URL:", `https://gaurs.giksindia.com${selectedDocument?.contentUrl}`)}

   {selectedDocument?.contentUrl ? (
  isPreviewable(selectedDocument.title) ? (
    <iframe
      key={selectedDocument.id}
      src={`https://gaurs.giksindia.com${selectedDocument.contentUrl.replace('&download=true', '')}`}
      title="PDF Viewer"
      style={{ width: "100%", height: "500px", border: '1px solid #ccc' }}
      type="application/pdf"
    />
  ) : (
    <div
      style={{
        width: '100%',
        height: '500px',
        border: '1px solid #ccc',
        display: 'flex',
        alignItems: 'center',
        justifyContent: 'center',
        background: '#f9f9f9',
        fontSize: '16px',
        color: '#666',
      }}
    >
      No preview available for this file type.
    </div>
  )
) : null}


        <div className="comments-section mt-3">
          <h4>Comments</h4>
          {comments.length > 0 ? (
            <ul>{renderComments(comments)}</ul>
          ) : (
            <p>No comments yet.</p>
          )}
          <div className="mt-3">
            <textarea
              className="form-control"
              value={newComment}
              onChange={(e) => setNewComment(e.target.value)}
              placeholder="Add a comment"
            />
            <button
              className="reply-btn mt-2"
              onClick={() => postComment(selectedDocument?.id)}
            >
              Post Comment
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>
{showHistoryModal && (
  <div className="history-modal-overlay">
    <div className="history-modal">
      {/* Header */}
      <div className="history-modal-header">
        <h3>📜 Document History</h3>
        <button className="history-close-btn" onClick={() => setShowHistoryModal(false)}>×</button>
      </div>

      {/* Modal Body */}
      <div className="history-modal-body">
        {documentHistory.length > 0 ? (
          <ul className="history-list">
            {documentHistory.map((entry, index) => (
              <li key={index} className="history-item">
                <div><strong>Version:</strong> {entry.version}</div>
                <div><strong>Created Date:</strong> {new Date(entry.createDate).toLocaleDateString()}</div>
                <div><strong>Status:</strong> {entry.status}</div>
              </li>
            ))}
          </ul>
        ) : (
          <p className="no-history">No history available</p>
        )}
      </div>

      {/* Footer */}
      <div className="history-modal-footer">
        <button className="history-close-btn-footer" onClick={() => setShowHistoryModal(false)}>Close</button>
      </div>
    </div>
  </div>
)}


    </div>
  );
};

export default LiferayFoldersDocuments;
