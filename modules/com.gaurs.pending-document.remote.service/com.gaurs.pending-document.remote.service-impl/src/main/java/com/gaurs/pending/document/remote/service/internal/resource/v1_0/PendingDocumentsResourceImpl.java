package com.gaurs.pending.document.remote.service.internal.resource.v1_0;

import com.gaurs.pending.document.remote.service.dto.v1_0.PendingDocument;
import com.gaurs.pending.document.remote.service.resource.v1_0.PendingDocumentsResource;
import com.liferay.document.library.kernel.model.DLFileEntry;
import com.liferay.document.library.kernel.model.DLFileVersion;
import com.liferay.document.library.kernel.model.DLFolder;
import com.liferay.document.library.kernel.model.DLFolderConstants;
import com.liferay.document.library.kernel.service.DLAppLocalService;
import com.liferay.document.library.kernel.service.DLAppLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFileEntryLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFileVersionLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFolderLocalServiceUtil;
import com.liferay.document.library.util.DLURLHelperUtil;
import com.liferay.petra.string.StringPool;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.repository.model.FileEntry;
import com.liferay.portal.kernel.repository.model.FileVersion;
import com.liferay.portal.kernel.service.UserLocalService;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.WebKeys;
import com.liferay.portal.kernel.workflow.WorkflowConstants;
import com.liferay.portal.vulcan.pagination.Page;

import java.util.ArrayList;
import java.util.List;

import javax.validation.constraints.NotNull;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;
import org.osgi.service.component.annotations.ServiceScope;

/**
 * @author Atul Kathayat
 */

@Component(
    properties = "OSGI-INF/liferay/rest/v1_0/pending-documents.properties",
    scope = ServiceScope.PROTOTYPE,
    service = PendingDocumentsResource.class
)
public class PendingDocumentsResourceImpl extends BasePendingDocumentsResourceImpl {

    @Override
    public Page<PendingDocument> getPendingDocumentsByFolderId(@NotNull Integer folderId) throws Exception {

        List<PendingDocument> pendingDocs = new ArrayList<>();

        System.out.println("========== [PendingDocAPI] ==========");
        System.out.println("Received folder ID: " + folderId);

        DLFolder targetFolder = DLFolderLocalServiceUtil.getDLFolder(folderId);

        Long groupId = 41193L; // Replace with dynamic groupId if needed

        System.out.println("Checking folder: " + targetFolder.getName() + " (ID: " + targetFolder.getFolderId() + ")");

        // Build full folder path (e.g., Gaurs/Category/Project/Subfolder)
        String folderPath = buildFolderPath(targetFolder);
        System.out.println("Full folder path: " + folderPath);

        String[] pathParts = folderPath.split("/");

        String residentialFolder = (pathParts.length >= 1) ? pathParts[0] : "";
        String projectFolder = (pathParts.length >= 2) ? pathParts[1] : "";

        System.out.println("Residential Folder: " + residentialFolder);
        System.out.println("Project Folder: " + projectFolder);

        // Get files directly inside the folder
        List<DLFileEntry> fileEntries = DLFileEntryLocalServiceUtil.getFileEntries(targetFolder.getRepositoryId(), folderId);
        System.out.println("Found " + fileEntries.size() + " files in folder: " + targetFolder.getName());

        for (DLFileEntry fileEntry : fileEntries) {
            System.out.println("Checking file: " + fileEntry.getFileName() + " | Status: " + fileEntry.getStatus());
            DLFileVersion latestFileVersion = DLFileVersionLocalServiceUtil.getLatestFileVersion(fileEntry.getFileEntryId(), false);
        	int docStatus = latestFileVersion.getStatus();


            if (docStatus == WorkflowConstants.STATUS_PENDING) {

                FileEntry file = dlAppLocalService.getFileEntry(fileEntry.getFileEntryId());
                FileVersion latestFileVersionInterface = file.getLatestFileVersion();
         	    String downloadUrl = DLURLHelperUtil.getPreviewURL(
         	    		file, latestFileVersionInterface, getThemeDisplay(), StringPool.BLANK
         	    );

                String contentUrl = DLURLHelperUtil.getDownloadURL(
                        file, latestFileVersionInterface, getThemeDisplay(), StringPool.BLANK
                    );
                User uploader = userLocalService.getUser(fileEntry.getUserId());

                PendingDocument doc = new PendingDocument();
                doc.setId(Math.toIntExact(latestFileVersion.getFileEntryId()));
                doc.setTitle(latestFileVersion.getTitle());
                doc.setFileName(latestFileVersion.getFileName());
                doc.setStatus(PendingDocument.Status.PENDING);
                doc.setDownloadUrl(downloadUrl);
                doc.setUploaderName(uploader.getFullName());
                doc.setUploaderId(Long.valueOf(uploader.getUserId()));
                doc.setContentUrl(contentUrl);
                doc.setDateCreated(latestFileVersion.getCreateDate());
                doc.setDateModified(latestFileVersion.getModifiedDate());

                
                pendingDocs.add(doc);

                System.out.println("[DocAdded] Pending file: " + fileEntry.getFileName() + " | Uploader: " + uploader.getFullName());
            } else {
                System.out.println("[FileSkipped] File not in pending status: " + fileEntry.getFileName());
            }
        }

        System.out.println("Total pending documents found: " + pendingDocs.size());
        System.out.println("=====================================");

        return Page.of(pendingDocs);
    }

    private String buildFolderPath(DLFolder folder) throws Exception {
        StringBuilder pathBuilder = new StringBuilder();

        while (folder != null && folder.getParentFolderId() != DLFolderConstants.DEFAULT_PARENT_FOLDER_ID) {
            pathBuilder.insert(0, folder.getName());
            pathBuilder.insert(0, "/");
            folder = DLFolderLocalServiceUtil.fetchDLFolder(folder.getParentFolderId());
        }

        return pathBuilder.length() > 0 ? pathBuilder.substring(1) : "";
    }

    private ThemeDisplay getThemeDisplay() {
        return (ThemeDisplay) contextHttpServletRequest.getAttribute(WebKeys.THEME_DISPLAY);
    }

    @Reference
    private DLAppLocalService dlAppLocalService;

    @Reference
    private UserLocalService userLocalService;
}
