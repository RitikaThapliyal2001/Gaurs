package com.gaurs.project.creation.form.web.portlet;

import com.gaurs.project.creation.form.web.constants.ComGaursProjectCreationFormWebPortletKeys;
import com.liferay.document.library.kernel.model.DLFolder;
import com.liferay.document.library.kernel.model.DLFolderConstants;
import com.liferay.document.library.kernel.service.DLAppServiceUtil;
import com.liferay.document.library.kernel.service.DLFileEntryLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLFolderLocalServiceUtil;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.repository.model.FileEntry;
import com.liferay.portal.kernel.service.GroupLocalServiceUtil;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.WebKeys;

import java.io.InputStream;
import java.io.OutputStream;
import java.util.List;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(
    immediate = true,
    property = {
        "javax.portlet.name=" + ComGaursProjectCreationFormWebPortletKeys.COMGAURSPROJECTCREATIONFORMWEB,
        "mvc.command.name=/download/Doc/Structure"
    },
    service = MVCResourceCommand.class
)
public class DownloadDocStructureResourceCommand implements MVCResourceCommand {

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {
        try {
        	ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
            String projectCategory = ParamUtil.getString(resourceRequest, "projectCategory");
            String projectTitle = ParamUtil.getString(resourceRequest, "projectTitle");
            long GroupId=0;
            List<com.liferay.portal.kernel.model.Group> allGroups = GroupLocalServiceUtil.getGroups(themeDisplay.getCompanyId(), 0, true);
            for (com.liferay.portal.kernel.model.Group group : allGroups) {
            	System.out.println("group is----------"+group);
                	if(group.getGroupKey().equals("Admin Portal")){
                		GroupId =group.getGroupId();
                	}
                    break;
               }
            DLFolder gaursFolder = DLFolderLocalServiceUtil.getFolder(GroupId, DLFolderConstants.DEFAULT_PARENT_FOLDER_ID,"Gaurs");
            DLFolder categoryFolder = DLFolderLocalServiceUtil.getFolder(GroupId, gaursFolder.getFolderId(), projectCategory);
            DLFolder titleFolder = DLFolderLocalServiceUtil.getFolder(GroupId, categoryFolder.getFolderId(), projectTitle);
            if (titleFolder == null) {
                return false; 
            }
            resourceResponse.setContentType("application/zip");
            resourceResponse.setProperty("Content-Disposition", "attachment; filename=\"" + projectTitle + ".zip\"");

            try (OutputStream outputStream = resourceResponse.getPortletOutputStream();
                 ZipOutputStream zipOut = new ZipOutputStream(outputStream)) {

                addFolderToZip(titleFolder, "", zipOut);

                zipOut.finish();
            }

            return true;
        } catch (Exception e) {
            e.printStackTrace();
            throw new PortletException("Error while generating ZIP", e);
        }
    }

    private void addFolderToZip(DLFolder folder, String parentPath, ZipOutputStream zipOut) throws Exception {
        String folderPath = parentPath + folder.getName() + "/";
        zipOut.putNextEntry(new ZipEntry(folderPath));
        zipOut.closeEntry();

        List<DLFolder> subFolders = DLFolderLocalServiceUtil.getFolders(folder.getRepositoryId(), folder.getFolderId());
        for (DLFolder subFolder : subFolders) {
            addFolderToZip(subFolder, folderPath, zipOut);
        }
        List<FileEntry> fileEntries = DLAppServiceUtil.getFileEntries(folder.getRepositoryId(), folder.getFolderId());
        for (FileEntry fileEntry : fileEntries) {

            try {
                InputStream fileStream = DLFileEntryLocalServiceUtil.getFileAsStream(fileEntry.getFileEntryId(), fileEntry.getVersion());
                if (fileStream == null) {
                    continue;
                }

                zipOut.putNextEntry(new ZipEntry(folderPath + fileEntry.getFileName()));

                byte[] buffer = new byte[4096];
                int bytesRead;
                while ((bytesRead = fileStream.read(buffer)) != -1) {
                    zipOut.write(buffer, 0, bytesRead);
                }

                zipOut.closeEntry(); 
                fileStream.close(); 

            } catch (Exception e) {
            }
        }
    }
}
