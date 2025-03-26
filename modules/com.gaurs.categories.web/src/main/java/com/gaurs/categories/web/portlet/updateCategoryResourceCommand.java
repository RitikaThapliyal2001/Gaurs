package com.gaurs.categories.web.portlet;

import com.gaurs.categories.web.constants.ComGaursCategoriesWebPortletKeys;
import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.liferay.document.library.kernel.service.DLAppLocalServiceUtil;
import com.liferay.document.library.kernel.service.DLAppServiceUtil;
import com.liferay.portal.kernel.exception.PortalException;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.repository.model.Folder;
import com.liferay.portal.kernel.service.ServiceContext;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.HtmlUtil;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.WebKeys;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;
import java.io.IOException;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
        "javax.portlet.name=" + ComGaursCategoriesWebPortletKeys.COMGAURSCATEGORIESWEB,
        "mvc.command.name=/update/Category"
}, service = MVCResourceCommand.class)
public class updateCategoryResourceCommand implements MVCResourceCommand {

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        String oldCategory = HtmlUtil.unescape(ParamUtil.getString(resourceRequest, "oldCategory"));
        String newCategory = HtmlUtil.unescape(ParamUtil.getString(resourceRequest, "category"));
        String description = HtmlUtil.unescape(ParamUtil.getString(resourceRequest, "description"));
        String editStatus = HtmlUtil.unescape(ParamUtil.getString(resourceRequest, "editStatus"));
        long id = ParamUtil.getLong(resourceRequest, "id");

        JSONArray existingCategories = commonUtilService.getApi(resourceRequest, commonUtilService.constantsUtil("categories"));

        boolean categoryExists = false;
        if (existingCategories != null) {
            for (int i = 0; i < existingCategories.length(); i++) {
                JSONObject categoryObj = existingCategories.getJSONObject(i);
                String existingCategoryName = categoryObj.getString("category");

                if (existingCategoryName.equalsIgnoreCase(newCategory) && id != categoryObj.getLong("id")) {
                    categoryExists = true;
                    break;
                }
            }
        }
        JSONObject responseJSON = JSONFactoryUtil.createJSONObject();

        if (categoryExists) {
            responseJSON.put("success", false);
        } else {
            JSONObject apiRequestJSON = JSONFactoryUtil.createJSONObject();
            apiRequestJSON.put("category", newCategory);
            apiRequestJSON.put("description", description);
            apiRequestJSON.put("projectStatus", editStatus);

            commonUtilService.patchApi(apiRequestJSON, id, resourceRequest, commonUtilService.constantsUtil("categories"));

            if (!oldCategory.equals(newCategory)) {
                renameFolderInsideGaurs(resourceRequest, oldCategory, newCategory, description);
            }

            responseJSON.put("success", true);
        }

        try {
            resourceResponse.getWriter().write(responseJSON.toString());
        } catch (IOException e) {
            e.printStackTrace();
        }

        return false;
    }

    private void renameFolderInsideGaurs(ResourceRequest resourceRequest, String oldName, String newName, String description) {
        System.out.println("------renameFolderInsideGaurs--------");

        try {
            ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
            long groupId = themeDisplay.getScopeGroupId();

            long gaursFolderId;
            try {
                Folder gaursFolder = DLAppServiceUtil.getFolder(groupId, 0, "Gaurs");
                gaursFolderId = gaursFolder.getFolderId();
            } catch (PortalException e) {
                System.out.println("'Gaurs' folder not found!");
                return;
            }

            Folder folder = null;
            try {
                folder = DLAppServiceUtil.getFolder(groupId, gaursFolderId, oldName);
            } catch (PortalException e) {
                System.out.println("Folder not found inside 'Gaurs': " + oldName);
                return;
            }

            if (folder != null) {
                ServiceContext serviceContext = new ServiceContext();
                serviceContext.setUserId(themeDisplay.getUserId());

                DLAppLocalServiceUtil.updateFolder(
                    folder.getFolderId(),  
                    folder.getParentFolderId(),  
                    newName,                  
                    description, 
                    serviceContext          
                );
            }
        } catch (PortalException e) {
            e.printStackTrace();
        }
    }

    @Reference
    private ComGaursCommonUtil commonUtilService;
}
