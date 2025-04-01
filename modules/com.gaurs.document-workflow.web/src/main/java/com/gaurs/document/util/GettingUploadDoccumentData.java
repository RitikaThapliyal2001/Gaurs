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
    
    public static JSONArray getPendingDocuments(ThemeDisplay themeDisplay, String folderName, long groupId, long applicationId) {
        JSONArray jsonArray = JSONFactoryUtil.createJSONArray();
        
        try {
            System.out.println("🔍 [START] Fetching Pending Documents...");
            System.out.println("📌 Parameters → GroupID: " + groupId + ", ApplicationID: " + applicationId + ", FolderName: " + folderName);

            // Navigate to Workflow → Application ID → Folder Name
            DLFolder appFolder = DLFolderLocalServiceUtil.getFolder(groupId, DLFolderConstants.DEFAULT_PARENT_FOLDER_ID, "Workflow");
            System.out.println("📂 Found 'Workflow' folder: " + appFolder.getFolderId());

            DLFolder targetFolder = DLFolderLocalServiceUtil.getFolder(groupId, appFolder.getFolderId(), String.valueOf(applicationId));
            System.out.println("📂 Found 'ApplicationID' folder: " + targetFolder.getFolderId());

            DLFolder supportingFolder = DLFolderLocalServiceUtil.getFolder(groupId, targetFolder.getFolderId(), folderName);
            System.out.println("📂 Found 'FolderName' folder: " + supportingFolder.getFolderId());

            List<DLFileEntry> fileEntries = DLFileEntryLocalServiceUtil.getFileEntries(groupId, supportingFolder.getFolderId());
            System.out.println("📂 Total Documents Found: " + fileEntries.size());

            for (DLFileEntry fileEntry : fileEntries) {
                int docStatus = fileEntry.getStatus();
                System.out.println("🔍 Checking File: " + fileEntry.getFileName() + " | Status: " + docStatus);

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

                    jsonArray.put(fileObject);
                    System.out.println("✅ Added Pending Document: " + fileEntry.getFileName());
                } else {
                    System.out.println("❌ Skipping File: " + fileEntry.getFileName() + " (Not Pending, Status: " + docStatus + ")");
                }
            }

            if (jsonArray.length() == 0) {
                System.out.println("⚠️ No pending documents found.");
            }

            System.out.println("🔍 [END] Fetching Pending Documents Completed.");
        } catch (NoSuchFolderException e) {
            System.err.println("❌ ERROR: Folder not found! Please check the folder hierarchy.");
            e.printStackTrace();
        } catch (Exception e) {
            System.err.println("❌ ERROR: An unexpected error occurred while fetching pending documents.");
            e.printStackTrace();
        }

        return jsonArray;
    }

}

