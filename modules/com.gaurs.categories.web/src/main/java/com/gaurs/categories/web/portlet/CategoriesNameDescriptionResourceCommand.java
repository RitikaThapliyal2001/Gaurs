package com.gaurs.categories.web.portlet;

import com.gaurs.categories.web.constants.ComGaursCategoriesWebPortletKeys;
import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.liferay.document.library.kernel.model.DLFolder;
import com.liferay.document.library.kernel.service.DLFolderLocalServiceUtil;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.ServiceContext;
import com.liferay.portal.kernel.service.ServiceContextFactory;
import com.liferay.portal.kernel.util.HtmlUtil;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.PortalUtil;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(
    immediate = true,
    property = {
        "javax.portlet.name=" + ComGaursCategoriesWebPortletKeys.COMGAURSCATEGORIESWEB,
        "mvc.command.name=/add/Category"
    },
    service = MVCResourceCommand.class
)
public class CategoriesNameDescriptionResourceCommand implements MVCResourceCommand {

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {
        try {
            long groupId = PortalUtil.getScopeGroupId(resourceRequest);
            long userId = PortalUtil.getUserId(resourceRequest);

            String title = HtmlUtil.unescape(ParamUtil.getString(resourceRequest, "title"));
            String description = HtmlUtil.unescape(ParamUtil.getString(resourceRequest, "description"));

            ServiceContext serviceContext = ServiceContextFactory.getInstance(resourceRequest);

            long gaursFolderId = getFolderId(groupId, "Gaurs");

            if (gaursFolderId == 0) {
                return false; 
            }

            long categoryFolderId = getFolderId(groupId, title, gaursFolderId);

            if (categoryFolderId > 0) {
                System.out.println("Folder already exists inside 'Gaurs': " + title);
            } else {
                long newFolderId = getOrCreateFolder(userId, groupId, gaursFolderId, title, description, serviceContext);
                System.out.println("New folder created inside 'Gaurs': " + title + " (ID: " + newFolderId + ")");
            }

            SimpleDateFormat formatter = new SimpleDateFormat("yyyy-MM-dd");
            String currentDate = formatter.format(new Date());

            JSONObject apiRequestJSON = JSONFactoryUtil.createJSONObject();
            apiRequestJSON.put("category", title);
            apiRequestJSON.put("createdDate", currentDate);
            apiRequestJSON.put("description", description);
            
            commonUtilService.postApi(apiRequestJSON, resourceRequest, commonUtilService.constantsUtil("categories"));

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    /**
     * Get folder ID by name (for root folders)
     */
    private long getFolderId(long groupId, String folderName) {
        return getFolderId(groupId, folderName, 0);
    }

    /**
     * Get folder ID by name (for nested folders)
     */
    private long getFolderId(long groupId, String folderName, long parentFolderId) {
        try {
            List<DLFolder> folders = DLFolderLocalServiceUtil.getFolders(groupId, parentFolderId);
            for (DLFolder folder : folders) {
                if (folder.getName().equalsIgnoreCase(folderName)) {
                    return folder.getFolderId();
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    /**
     * Create folder if not exists
     */
    private long getOrCreateFolder(long userId, long groupId, long parentFolderId, String folderName, String description, ServiceContext serviceContext) {
        try {
            long existingFolderId = getFolderId(groupId, folderName, parentFolderId);
            if (existingFolderId > 0) {
                return existingFolderId; 
            }

            DLFolder folder = DLFolderLocalServiceUtil.addFolder(
                    null, userId, groupId, groupId, false, parentFolderId, folderName, description,
                    false, serviceContext
            );
            return folder.getFolderId();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Reference
    private ComGaursCommonUtil commonUtilService;
}
