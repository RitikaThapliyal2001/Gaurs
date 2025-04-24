import React, { useEffect, useState } from 'react';
import DataTable from 'react-data-table-component';
import axios from 'axios';
import ReactQuill from 'react-quill';
import { ActivityIcon, Add, CalendarIcon, Connected, Court4, Document, Expenses, FeeReceived, Next, Notes, TeamIcon, Timesheet, Update } from "../icons";

export default function Activity() {
    const [activities, setActivities] = useState([]);
    const [loading, setLoading] = useState(false);
    const [comment, setComment] = useState('');
     const [informConsultant, setInformConsultant] = useState(false);
    const [file, setFile] = useState([]);
    const [showDocument, setShowDocument] = useState(null);
    const [fileCount, setFileCount] = useState(0);

    const fetchActivities = async () => {
        setLoading(true);
        try {
            const response = await axios.get('https://gaurs.giksindia.com/o/c/projectactivities/',
                {
                    headers: {
                        Authorization: "Basic " + btoa("admin@gaurs.giksindia.com:Giks@123"),
                    },
                }
            );
            console.log('Fetched activities:', response.data); // Add this
            setActivities(response.data.items || []);
        } catch (error) {
            console.error('Error fetching activities:', error);
        } finally {
            setLoading(false);
        }
    };

    useEffect(() => {
        fetchActivities();
    }, []);

    const handleFileUpload = (e) => {
        const selectedFile = e.target.files[0]; // only one file
        console.log("Selected File:", selectedFile);
        if (selectedFile) {
          setFile(selectedFile);
          console.log("Inside file submit - File name:", selectedFile.name);
          setFileCount(1);
        } else {
          setFile(null);
          setFileCount(0);
        }
      };
    const handleSubmit = async () => {
        console.log("inside handle submit with values - Comment- " + comment + " Inform consultant - " + informConsultant + " and file " + file);
        try {
            let response;
            if (file) {
                console.log("Inside file submit - File name:", file.name);
            
                const formdata = new FormData();
                formdata.append("file", file);
                formdata.append("title", file.name); // required
                formdata.append("fileName", file.name); // optional
            
                const requestOptions = {
                    method: "POST",
                    headers: {
                        "Authorization": "Basic YWRtaW5AZ2F1cnMuZ2lrc2luZGlhLmNvbTpHaWtzQDEyMw==",
                    },
                    body: formdata,
                    credentials: "include",
                    redirect: "follow"
                };
            
                response = await fetch("https://gaurs.giksindia.com/o/headless-delivery/v1.0/document-folders/96351/documents", requestOptions);
            }
                const result = await response.json();
                console.log("Response of API:", result.id);
                 if(result!=null&&result.id>0){
                    let fileEntryId=result.id;
                    const raw = JSON.stringify({
                        "activityFile": fileEntryId,
                        "comment": comment,
                        "informConsultant": informConsultant,
                      });
                 }else{
                    const raw = JSON.stringify({
                        "comment": comment,
                        "informConsultant": informConsultant,
                      });
                 }
                
                 response = await fetch("https://gaurs.giksindia.com/o/c/projectactivities/", {
                    method: 'POST',
                    headers: {
                      'Authorization': 'Basic ' + btoa('admin@gaurs.giksindia.com:Giks@123'),
                      'Content-Type': 'application/json',
                    },
                    body: raw,
                  });
                  if(response.status==200){
                    Liferay.Util.openToast({
                        message: 'Activity submitted successfully.',
                        type: 'success',
                    });
                  }
                
            
            fetchActivities();
            setComment('');
            setInformConsultant(false);
            setFile(null);
            setFileCount(0);
        } catch (err) {
            Liferay.Util.openToast({
                message: 'An error occurred while submitting.',
                type: 'danger',
            });
            console.error("Error submitting activity:", err);
        }
    };


    // const handlePreviewDocument = (doc) => {
    //     setShowDocument(doc);
    // };
    // const isPreviewable = (fileName) => {
    //     const previewableExtensions = ['pdf', 'doc', 'docx', 'xls', 'xlsx', 'ppt', 'pptx'];
    //     const ext = fileName?.split('.').pop()?.toLowerCase();
    //     return previewableExtensions.includes(ext);
    // };
    // DT Initializtion
    // const columns = [
    //     {
    //         name: 'S. No',
    //         selector: (row, index) => index + 1,
    //         sortable: true,
    //     },
    //     {
    //         name: 'Comment',
    //         selector: row => row.comment || '-',
    //         sortable: true,
    //     },
    //     {
    //         name: 'Consultant Informed',
    //         selector: row => (row.informConsultant ? 'Yes' : 'No'),
    //         sortable: true,
    //     },
    //     {
    //         name: 'File Preview',
    //         cell: row => {
    //             const previewUrl = row.file?.link?.href
    //                 ? `https://gaurs.giksindia.com${row.file.link.href.replace('&download=true', '')}`
    //                 : null;

    //             return previewUrl ? (
    //                 <a href={previewUrl} target="_blank" rel="noopener noreferrer">
    //                     {row.file.name}
    //                 </a>
    //             ) : '-';
    //         },
    //     },
    //     {
    //         name: 'Creator Name',
    //         selector: row => row.creator?.name || '-',
    //         sortable: true,
    //     },
    //     {
    //         name: 'Created Date',
    //         selector: row => new Date(row.dateCreated).toLocaleDateString(),
    //         sortable: true,
    //     },
    //     {
    //         name: 'Created Time',
    //         selector: row => new Date(row.dateCreated).toLocaleTimeString([], {
    //             hour: '2-digit',
    //             minute: '2-digit',
    //         }),
    //         sortable: true,
    //     },
    // {
    //     name: 'Action',
    //     style: {
    //         flexGrow: '1',
    //     },
    //     cell: (row) => (
    //         <div style={{ display: 'flex' }}>
    //             <button
    //                 type="button"
    //                 className="view-here"
    //                 onClick={() => handlePreviewDocument(row)}
    //                 data-bs-toggle="modal"
    //                 data-bs-target="#documentModal">
    //                 Preview Document
    //             </button>
    //         </div>
    //         ),
    //     ignoreRowClick: true,
    //     allowOverflow: true,
    //     button: true,
    // },
    // ];

    return (
        <div className="activity-review-wrapper">
            <h4>Activity / History</h4>
            <ReactQuill theme='snow' value={comment} onChange={setComment} />
            <form>
                <div className="d-flex">
                    <div className="radio-box">
                        <h2>Would you like to inform Consultant(s)?</h2>
                        <div className="radioWrapper mb-3">
                            <label>
                                <input
                                    type="radio"
                                    name="informConsultant"
                                    // checked={informConsultant === true}
                                    onChange={() => setInformConsultant(true)}
                                />
                                Yes
                            </label>
                            <label className="ms-3">
                                <input
                                    type="radio"
                                    name="informConsultant"
                                    // checked={informConsultant === false}
                                    onChange={() => setInformConsultant(false)}
                                />
                                No
                            </label>
                        </div>
                    </div>
                    <div class="enhanced-file-upload ml-4"><h2>Upload File</h2><div class="right"><input type="file" className="enhanced-file-input" id="activityFile" hidden multiple onChange={handleFileUpload} /><label class="custom-upload" for="activityFile"><span><svg class="mr-2" width="14" height="17" viewBox="0 0 14 17" fill="none" xmlns="http://www.w3.org/2000/svg"><path d="M5 13H9C9.55 13 10 12.55 10 12V6.99997H11.59C12.48 6.99997 12.93 5.91997 12.3 5.28997L7.71 0.699971C7.32 0.309971 6.69 0.309971 6.3 0.699971L1.71 5.28997C1.08 5.91997 1.52 6.99997 2.41 6.99997H4V12C4 12.55 4.45 13 5 13ZM1 15H13C13.55 15 14 15.45 14 16C14 16.55 13.55 17 13 17H1C0.45 17 0 16.55 0 16C0 15.45 0.45 15 1 15Z" fill="#333"></path></svg>Upload</span><span class="file-length">{fileCount > 0 ? `${fileCount} file${fileCount > 1 ? 's' : ''} uploaded` : ''}</span></label></div></div>
                </div>

                {/* <input
                    type="file"
                    onChange={handleFileUpload}
                    id="activityFile" multiple
                /> */}
                <div className='submit-btn-box'>
                    <button
                        type="button"
                        className="submit-btn"
                        onClick={handleSubmit}
                    >
                        Submit
                    </button>
                </div>
            </form>

            {/* <DataTable
                columns={columns}
                data={activities}
                progressPending={loading}
                pagination
                highlightOnHover
                striped
                className="mt-4"
            /> */}
            <div className={`activityFormWrapper mt-3`}>
                {activities.length === 0 ? (
                    <p>No activities available.</p>
                ) : (
                    activities.map((activity, index) => (
                        <div key={index} className="documentReviewWrapper">
                            <h6>{activity.creator?.name || "Creator name"}</h6>
                            <p class="mb-2">{activity.comment || "N/A"}</p>
                            <div className="d-flex flex-wrap gap-4 mb-2">
                                <div className="documentWrapper">
                                    <p className="mb-0">Added Attachment</p>
                                    <h2 className="mb-1">
                                        {activity.activityFile?.link?.href ? (
                                            <a href={`https://gaurs.giksindia.com${activity.activityFile.link.href.replace('&download=true', '')}`}>
                                                {activity.activityFile.name || "No attachment"}
                                            </a>
                                        ) : (
                                            "No attachment"
                                        )}
                                    </h2>
                                </div>
                            </div>
                            <div className="timestampWrapper">
                                <span className="timestamp">
                                    <CalendarIcon color="#898989" />
                                    <span>
                                        {activity.dateCreated || "N/A"}
                                    </span>
                                </span>
                                <span className="timestamp">
                                    <CalendarIcon color="#898989" />
                                    <span>
                                        {activity.dateCreated || "N/A"}
                                    </span>
                                </span>
                            </div>
                            <hr className="horizontalRow" />
                        </div>
                    ))
                )}
            </div>


            {/* <div
                className="modal fade"
                id="documentModal"
                tabIndex="-1"
                aria-labelledby="documentModalLabel"
                aria-hidden="true">
                <div className="modal-dialog modal-lg">
                    <div className="modal-content">
                        <div className="modal-header">
                            <h5 className="modal-title" id="documentModalLabel">
                                {showDocument?.file.name || 'Document Viewer'}
                            </h5>
                            <button
                                type="button"
                                className="btn-close"
                                data-bs-dismiss="modal"
                                aria-label="Close"
                            ></button>
                        </div>
                        <div className="modal-body">
                            {console.log("Document URL:", `https://gaurs.giksindia.com${showDocument?.file.link.href}`)}

                            {showDocument?.file.link.href ? (
                                isPreviewable(showDocument.file.name) ? (
                                    <iframe
                                        key={showDocument.file.id}
                                        src={`https://gaurs.giksindia.com${showDocument.file.link.href.replace('&download=true', '')}`}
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
                        </div>
                    </div>
                </div>
            </div> */}
        </div>
    );
}
