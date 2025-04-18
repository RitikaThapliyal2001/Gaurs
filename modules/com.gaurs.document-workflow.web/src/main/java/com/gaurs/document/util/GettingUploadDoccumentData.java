package com.gaurs.document.util;

import com.liferay.bookmarks.exception.NoSuchFolderException;
import com.liferay.document.library.kernel.model.DLFileEntry;
import com.liferay.document.library.kernel.model.DLFolder;
import com.liferay.document.library.kernel.model.DLFolderConstants;
import com.liferay.document.library.kernel.service.DLAppLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFileEntryLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFolderLocalServiceUtil;
import com.liferay.document.library.util.DLURLHelperUtil;
import com.liferay.petra.string.StringPool;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.repository.model.FileEntry;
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

            // Get the main "Workflow" folder
            DLFolder workflowFolder = DLFolderLocalServiceUtil.getFolder(groupId, DLFolderConstants.DEFAULT_PARENT_FOLDER_ID, "Gaurs");
            System.out.println("Found 'Gaurs' folder: " + workflowFolder.getFolderId());

            // Start recursive traversal (Initially, residentialFolder and projectFolder will be empty)
            traverseAndFetchPendingDocs(jsonArray, themeDisplay, groupId, workflowFolder, "Gaurs", "", "");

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

    private static void traverseAndFetchPendingDocs(JSONArray jsonArray, ThemeDisplay themeDisplay, long groupId, DLFolder folder, String parentPath, String residentialFolder, String projectFolder) {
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
                traverseAndFetchPendingDocs(jsonArray, themeDisplay, groupId, subFolder, currentPath, residentialFolder, projectFolder);
            }

            // Get all files in the current folder
            List<DLFileEntry> fileEntries = DLFileEntryLocalServiceUtil.getFileEntries(groupId, folder.getFolderId());
            System.out.println("Total Documents Found in '" + folder.getName() + "': " + fileEntries.size());

            for (DLFileEntry fileEntry : fileEntries) {
                int docStatus = fileEntry.getStatus();
                System.out.println("Checking File: " + fileEntry.getFileName() + " | Status: " + docStatus);

                // Check if document is in pending status
                if (docStatus == WorkflowConstants.STATUS_PENDING) {
                    FileEntry liferayFileEntry = DLAppLocalServiceUtil.getFileEntry(fileEntry.getFileEntryId());
                    String fileUrl = DLURLHelperUtil.getPreviewURL(
                        liferayFileEntry, liferayFileEntry.getFileVersion(), themeDisplay, StringPool.BLANK, false, true
                    );

                    JSONObject fileObject = JSONFactoryUtil.createJSONObject();
                    fileObject.put("fileName", fileEntry.getFileName());
                    fileObject.put("fileEntryId", fileEntry.getFileEntryId());
                    fileObject.put("downloadLink", fileUrl);
                    fileObject.put("defaultfolderName", folder.getName());  // Direct Folder Name
                    fileObject.put("folderPath", parentPath); // Full Folder Path
                    fileObject.put("categoryFolder", residentialFolder); // Residential Folder
                    fileObject.put("projectFolder", projectFolder); // Project Folder
                    fileObject.put("uploader", fileEntry.getUserName());

                    jsonArray.put(fileObject);
                    System.out.println("Added Pending Document: " + fileEntry.getFileName() + " | Folder: " + folder.getName() + " | Path: " + parentPath);
                } else {
                    System.out.println("Skipping File: " + fileEntry.getFileName() + " (Not Pending, Status: " + docStatus + ")");
                }
            }
        } catch (Exception e) {
            System.err.println("ERROR: Failed to fetch documents from folder: " + folder.getName());
            e.printStackTrace();
        }
    }

}

