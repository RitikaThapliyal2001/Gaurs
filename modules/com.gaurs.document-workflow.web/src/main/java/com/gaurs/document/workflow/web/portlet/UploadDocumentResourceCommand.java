package com.gaurs.document.workflow.web.portlet;

import com.gaurs.document.util.GaurDocumentUtil;
import com.gaurs.document.workflow.web.constants.ComGaursDocumentWorkflowWebPortletKeys;
import com.liferay.document.library.kernel.model.DLFileEntry;
import com.liferay.document.library.kernel.model.DLFolder;
import com.liferay.document.library.kernel.service.DLAppLocalService;
import com.liferay.document.library.kernel.service.DLFileEntryLocalService;
import com.liferay.document.library.kernel.service.DLFileVersionLocalService;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.repository.model.FileEntry;
import com.liferay.portal.kernel.service.ServiceContext;
import com.liferay.portal.kernel.service.ServiceContextFactory;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.upload.UploadPortletRequest;
import com.liferay.portal.kernel.util.FileUtil;
import com.liferay.portal.kernel.util.MimeTypesUtil;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.PortalUtil;
import com.liferay.portal.kernel.util.Validator;
import com.liferay.portal.kernel.util.WebKeys;

import java.io.File;
import java.util.Date;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(
    immediate = true,
    property = {
        "javax.portlet.name=" + ComGaursDocumentWorkflowWebPortletKeys.COMGAURSDOCUMENTWORKFLOWWEB,
        "mvc.command.name=/upload/document/Data"
    },
    service = MVCResourceCommand.class
)
public class UploadDocumentResourceCommand implements MVCResourceCommand {

    private static final String ROOT_FOLDER_NAME = "Workflow";
    private static final Log _log = LogFactoryUtil.getLog(UploadDocumentResourceCommand.class);

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
        String fileID = ParamUtil.getString(resourceRequest, "fileID");
        System.out.println("-------fileID"+fileID);
        String folderName = ParamUtil.getString(resourceRequest, "folderName");
        System.out.println("-------folderName"+folderName);

        UploadPortletRequest uploadPortletRequest = PortalUtil.getUploadPortletRequest(resourceRequest);
        String[] fileNames = uploadPortletRequest.getFileNames(fileID);
        System.out.println("-------fileNames"+fileNames);
        File[] fileList = uploadPortletRequest.getFiles(fileID);
        System.out.println("-------fileList"+fileList);
        if (Validator.isNull(fileList) || fileList.length == 0) {
            _log.error("No files received for upload.");
            return false;
        }

        ServiceContext serviceContext;
        DLFolder dlFolder = null;
        JSONArray jsonArray = JSONFactoryUtil.createJSONArray();

        try {
            // Ensure the folder exists
            dlFolder = GaurDocumentUtil.createSubFolder(
                    themeDisplay.getUserId(),
                    themeDisplay.getScopeGroupId(),
                    folderName,
                    ROOT_FOLDER_NAME
            );

            for (int i = 0; i < fileList.length; i++) {
                File fileItem = fileList[i];
                String fileName = fileNames[i];

                if (Validator.isNotNull(fileItem) && Validator.isNotNull(fileName)) {
                    String mimeType = MimeTypesUtil.getContentType(fileName);
                    serviceContext = ServiceContextFactory.getInstance(DLFileEntry.class.getName(), resourceRequest);

                    byte[] fileBytes = FileUtil.getBytes(fileItem); // Convert file to byte array
                    Date displayDate = null;
                    Date expirationDate = null;
                    Date reviewDate = null;

                    FileEntry fileEntry = _dlAppLocalService.addFileEntry(
                        null, // External reference code (optional, can be null)
                        themeDisplay.getUserId(),
                        themeDisplay.getScopeGroupId(),
                        dlFolder.getFolderId(),
                        fileName,
                        mimeType,
                        fileBytes, // Byte array of file
                        displayDate,
                        expirationDate,
                        reviewDate,
                        serviceContext
                    );


                    JSONObject fileData = JSONFactoryUtil.createJSONObject();
                    fileData.put("fileName", fileEntry.getTitle());
                    fileData.put("fileURL", "/documents/" + themeDisplay.getScopeGroupId() + "/" +
                            dlFolder.getFolderId() + "/" + fileEntry.getTitle());

                    jsonArray.put(fileData);
                }
            }
            System.out.println("---------------jsonArray"+jsonArray);
            JSONObject responseObject = JSONFactoryUtil.createJSONObject();
            responseObject.put("fileData", jsonArray);
            responseObject.put("JSON_LENGTH", jsonArray.length());

            resourceResponse.getWriter().print(responseObject.toString());

        } catch (Exception e) {
            _log.error("Error uploading document: " + e.getMessage(), e);
            return false;
        }

        _log.info("File upload completed.");
        return true;
    }

    @Reference
    private DLFileEntryLocalService _dlFileEntryLocalService;

    @Reference
    private DLFileVersionLocalService _dlFileVersionLocalService;

    @Reference
    private DLAppLocalService _dlAppLocalService;
}
