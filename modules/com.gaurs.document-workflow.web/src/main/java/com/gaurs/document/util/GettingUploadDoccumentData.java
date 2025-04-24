package com.gaurs.document.util;

import com.liferay.bookmarks.exception.NoSuchFolderException;
import com.liferay.document.library.kernel.model.DLFileEntry;
import com.liferay.document.library.kernel.model.DLFileVersion;
import com.liferay.document.library.kernel.model.DLFolder;
import com.liferay.document.library.kernel.model.DLFolderConstants;
import com.liferay.document.library.kernel.service.DLAppLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFileEntryLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFileVersionLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFolderLocalServiceUtil;
import com.liferay.document.library.util.DLURLHelperUtil;
import com.liferay.petra.string.StringPool;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.repository.model.FileEntry;
import com.liferay.portal.kernel.repository.model.FileVersion;
import com.liferay.portal.kernel.service.RoleLocalServiceUtil;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.workflow.WorkflowConstants;

import java.util.List;

public class GettingUploadDoccumentData {
    
    public static JSONArray getAllDocumentsInJSON(ThemeDisplay themeDisplay, String folderName, long groupId,
            long applicationId) {
        JSONArray jsonArray = JSONFactoryUtil.createJSONArray();
        try {
            DLFolder appFolder = DLFolderLocalServiceUtil.getFolder(groupId, DLFolderConstants.DEFAULT_PARENT_FOLDER_ID, "Workflow");
            DLFolder targetFolder = DLFolderLocalServiceUtil.getFolder(groupId, appFolder.getFolderId(), String.valueOf(applicationId));
            DLFolder supportingFolder = DLFolderLocalServiceUtil.getFolder(groupId, targetFolder.getFolderId(), folderName);

            List<DLFileEntry> fileEntries = DLFileEntryLocalServiceUtil.getFileEntries(groupId, supportingFolder.getFolderId());

            for (DLFileEntry fileEntry : fileEntries) {
                FileEntry liferayFileEntry = DLAppLocalServiceUtil.getFileEntry(fileEntry.getFileEntryId());
                String fileUrl = DLURLHelperUtil.getDownloadURL(liferayFileEntry, liferayFileEntry.getFileVersion(),
                        themeDisplay, StringPool.BLANK, false, true);

                JSONObject fileObject = JSONFactoryUtil.createJSONObject();
                fileObject.put("fileName", fileEntry.getFileName());
                fileObject.put("downloadLink", fileUrl);

                jsonArray.put(fileObject);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return jsonArray;
    }
    
//    public static JSONArray getPendingDocuments(ThemeDisplay themeDisplay, String folderName, long groupId, long applicationId) {
//        JSONArray jsonArray = JSONFactoryUtil.createJSONArray();
//        
//        try {
//            System.out.println("Fetching Pending Documents...");
//            System.out.println("Parameters → GroupID: " + groupId + ", ApplicationID: " + applicationId + ", FolderName: " + folderName);
//
//            // Navigate to Workflow → Application ID → Folder Name
//            DLFolder appFolder = DLFolderLocalServiceUtil.getFolder(groupId, DLFolderConstants.DEFAULT_PARENT_FOLDER_ID, "Workflow");
//            System.out.println("Found 'Workflow' folder: " + appFolder.getFolderId());
//
//            DLFolder targetFolder = DLFolderLocalServiceUtil.getFolder(groupId, appFolder.getFolderId(), String.valueOf(applicationId));
//            System.out.println("Found 'ApplicationID' folder: " + targetFolder.getFolderId());
//
//            DLFolder supportingFolder = DLFolderLocalServiceUtil.getFolder(groupId, targetFolder.getFolderId(), folderName);
//            System.out.println("Found 'FolderName' folder: " + supportingFolder.getFolderId());
//
//            List<DLFileEntry> fileEntries = DLFileEntryLocalServiceUtil.getFileEntries(groupId, supportingFolder.getFolderId());
//            System.out.println("Total Documents Found: " + fileEntries.size());
//
//            for (DLFileEntry fileEntry : fileEntries) {
//                int docStatus = fileEntry.getStatus();
//                System.out.println("Checking File: " + fileEntry.getFileName() + " | Status: " + docStatus);
//
//                // Check if document is in pending status
//                if (docStatus == WorkflowConstants.STATUS_PENDING) {
//                    FileEntry liferayFileEntry = DLAppLocalServiceUtil.getFileEntry(fileEntry.getFileEntryId());
//                    String fileUrl = DLURLHelperUtil.getPreviewURL(
//                        liferayFileEntry, liferayFileEntry.getFileVersion(), themeDisplay, StringPool.BLANK, false, true
//                    );
//
//                    JSONObject fileObject = JSONFactoryUtil.createJSONObject();
//                    fileObject.put("fileName", fileEntry.getFileName());
//                    fileObject.put("fileEntryId", fileEntry.getFileEntryId());
//                    fileObject.put("downloadLink", fileUrl);
//
//                    jsonArray.put(fileObject);
//                    System.out.println("Added Pending Document: " + fileEntry.getFileName());
//                } else {
//                    System.out.println("Skipping File: " + fileEntry.getFileName() + " (Not Pending, Status: " + docStatus + ")");
//                }
//            }
//
//            if (jsonArray.length() == 0) {
//                System.out.println("No pending documents found.");
//            }
//
//            System.out.println("END Fetching Pending Documents Completed.");
//        } catch (NoSuchFolderException e) {
//            System.err.println("ERROR: Folder not found! Please check the folder hierarchy.");
//            e.printStackTrace();
//        } catch (Exception e) {
//            System.err.println("ERROR: An unexpected error occurred while fetching pending documents.");
//            e.printStackTrace();
//        }
//
//        return jsonArray;
//    }

    
    
    public static JSONArray getPendingDocuments(ThemeDisplay themeDisplay, long groupId) {
        JSONArray jsonArray = JSONFactoryUtil.createJSONArray();

        try {
            System.out.println("Fetching Pending Documents from all subfolders...");
            
            User currentUser = themeDisplay.getUser();
            System.out.println("currentUser"+currentUser);
            String userDepartment = getCustomField(currentUser, "Department");
            System.out.println("--currentUser--userDepartment-------"+userDepartment);
            String consultantType = getCustomField(currentUser, "Consultant Type");
            System.out.println("--currentUser--consultantType-------"+consultantType);
            boolean isGaurAdmin = isGaurAdmin(currentUser);
            System.out.println("--currentUser--isGaurAdmin-------"+isGaurAdmin);



            // Get the main "Workflow" folder
            DLFolder workflowFolder = DLFolderLocalServiceUtil.getFolder(groupId, DLFolderConstants.DEFAULT_PARENT_FOLDER_ID, "Gaurs");
            System.out.println("Found 'Gaurs' folder: " + workflowFolder.getFolderId());

            // Start recursive traversal (Initially, residentialFolder and projectFolder will be empty)
            traverseAndFetchPendingDocs(jsonArray, themeDisplay, groupId, workflowFolder, "Gaurs", "", "", userDepartment, isGaurAdmin,consultantType);


            if (jsonArray.length() == 0) {
                System.out.println("No pending documents found.");
            }

            System.out.println("END Fetching Pending Documents Completed.");
        } catch (NoSuchFolderException e) {
            System.err.println("ERROR: 'Gaurs' folder not found!");
            e.printStackTrace();
        } catch (Exception e) {
            System.err.println("ERROR: An unexpected error occurred while fetching pending documents.");
            e.printStackTrace();
        }

        return jsonArray;
    }

    private static void traverseAndFetchPendingDocs(JSONArray jsonArray, ThemeDisplay themeDisplay, long groupId, DLFolder folder, String parentPath, String residentialFolder, String projectFolder,String userDepartment, boolean isGaurAdmin, String consultantType) {
        try {
            // Get all subfolders of the current folder
            List<DLFolder> subFolders = DLFolderLocalServiceUtil.getFolders(groupId, folder.getFolderId());

            for (DLFolder subFolder : subFolders) {
                String currentPath = parentPath + "/" + subFolder.getName();

                // Agar yeh "Residential" folder hai to store karlo
                if (parentPath.equals("Gaurs")) {
                    residentialFolder = subFolder.getName();
                }

                // Agar yeh "Project1" folder hai to store karlo
                if (parentPath.equals("Gaurs/" + residentialFolder)) {
                    projectFolder = subFolder.getName();
                }

                System.out.println("Checking Folder: " + currentPath + " | Residential: " + residentialFolder + " | Project: " + projectFolder);

                // Recursively fetch documents from subfolders
                traverseAndFetchPendingDocs(jsonArray, themeDisplay, groupId, subFolder, currentPath, residentialFolder, projectFolder,userDepartment,isGaurAdmin,consultantType);
            }

            // Get all files in the current folder
            List<DLFileEntry> fileEntries = DLFileEntryLocalServiceUtil.getFileEntries(groupId, folder.getFolderId());
            System.out.println("Total Documents Found in '" + folder.getName() + "': " + fileEntries.size());

            for (DLFileEntry fileEntry : fileEntries) {
            	DLFileVersion latestFileVersion = DLFileVersionLocalServiceUtil.getLatestFileVersion(fileEntry.getFileEntryId(), false);
            	int docStatus = latestFileVersion.getStatus();


            	User uploaderUser = UserLocalServiceUtil.getUser(latestFileVersion.getUserId());
            	String uploaderDepartment = getCustomField(uploaderUser, "Department");
            	String uploaderConsultantType = getCustomField(uploaderUser, "Consultant Type");
            	System.out.println("------uploaderDepartment-"+uploaderDepartment);
            	System.out.println("--uploaderUser--uploaderConsultantType-------"+uploaderConsultantType);

            	if (docStatus == WorkflowConstants.STATUS_PENDING &&
            		    (isGaurAdmin || (
            		        uploaderDepartment != null &&
            		        uploaderDepartment.equalsIgnoreCase(userDepartment) &&
            		        (
            		            (uploaderConsultantType.equalsIgnoreCase("Internal Consultant") && consultantType.equalsIgnoreCase("Internal Consultant")) ||
            		            (uploaderConsultantType.equalsIgnoreCase("External Consultant") && consultantType.equalsIgnoreCase("External Consultant"))
            		        )
            		    ))) {

            	    FileEntry liferayFileEntry = DLAppLocalServiceUtil.getFileEntry(fileEntry.getFileEntryId());

            	    FileVersion latestFileVersionInterface = liferayFileEntry.getLatestFileVersion();
            	    String fileUrl = DLURLHelperUtil.getPreviewURL(
            	        liferayFileEntry, latestFileVersionInterface, themeDisplay, StringPool.BLANK
            	    );

            	    JSONObject fileObject = JSONFactoryUtil.createJSONObject();
            	    fileObject.put("fileName", latestFileVersion.getFileName());
            	    fileObject.put("fileEntryId", fileEntry.getFileEntryId());
            	    fileObject.put("downloadLink", fileUrl);
            	    fileObject.put("version", latestFileVersion.getVersion());
            	    fileObject.put("status", WorkflowConstants.getStatusLabel(docStatus));
            	    fileObject.put("defaultfolderName", folder.getName());
            	    fileObject.put("folderPath", parentPath);
            	    fileObject.put("categoryFolder", residentialFolder);
            	    fileObject.put("projectFolder", projectFolder);
            	    fileObject.put("uploader", latestFileVersion.getUserName());

            	    jsonArray.put(fileObject);
            	    
            	    System.out.println("✅ Added Pending Document: " + latestFileVersion.getFileName());
            	} else {
            	    System.out.println("Skipping File: " + latestFileVersion.getFileName()
            	        + " | Status: " + docStatus + " (" + WorkflowConstants.getStatusLabel(docStatus) + ")");
            	}

            }
        } catch (Exception e) {
            System.err.println("ERROR: Failed to fetch documents from folder: " + folder.getName());
            e.printStackTrace();
        }
    }

    private static String getCustomField(User user, String fieldName) {
        try {
            return (String) user.getExpandoBridge().getAttribute(fieldName);
        } catch (Exception e) {
            System.err.println("Error fetching custom field '" + fieldName + "' for user: " + user.getUserId());
            return null;
        }
    }
    
    private static boolean isGaurAdmin(User user) {
        try {
            return RoleLocalServiceUtil.hasUserRole(
                user.getUserId(),
                user.getCompanyId(),
                "Gaur Admin",
                true // inherited
            );
        } catch (Exception e) {
            System.err.println("Failed to check if user is Gaur Admin");
            e.printStackTrace();
            return false;
        }
    }

}

