package com.gaurs.project.creation.form.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.project.creation.form.web.constants.ComGaursProjectCreationFormWebPortletKeys;
import com.liferay.counter.kernel.service.CounterLocalServiceUtil;
import com.liferay.document.library.kernel.model.DLFolder;
import com.liferay.document.library.kernel.model.DLFolderConstants;
import com.liferay.document.library.kernel.service.DLFolderLocalService;
import com.liferay.portal.kernel.exception.PortalException;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.ServiceContext;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.PortalUtil;
import com.liferay.portal.kernel.util.WebKeys;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(
    immediate = true,
    property = {
        "javax.portlet.name=" + ComGaursProjectCreationFormWebPortletKeys.COMGAURSPROJECTCREATIONFORMWEB,
        "mvc.command.name=/save/project/creation/form/detail"
    },
    service = MVCResourceCommand.class
)
public class ProjectCreationResourceCommand implements MVCResourceCommand {
	private static long PARENT_FOLDER_ID = DLFolderConstants.DEFAULT_PARENT_FOLDER_ID;

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {
    	
    	ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
    	
    	themeDisplay.getScopeGroupId();    	
            long groupId=0;
			groupId =themeDisplay.getScopeGroupId();    	
            long userId = PortalUtil.getUserId(resourceRequest);
            String projectTitle = ParamUtil.getString(resourceRequest, "projectTitle");
            String projectDate = ParamUtil.getString(resourceRequest, "projectDate");
            String description = ParamUtil.getString(resourceRequest, "description");
            String projectCategory = ParamUtil.getString(resourceRequest, "projectCategory");
            String expectedDeliveryDate = ParamUtil.getString(resourceRequest, "expectedDeliveryDate");

            JSONObject apiRequestJSON = JSONFactoryUtil.createJSONObject();
            apiRequestJSON.put("projectTitle", projectTitle);
            apiRequestJSON.put("projectDate", projectDate);
            apiRequestJSON.put("description", description);
            apiRequestJSON.put("projectCategory", projectCategory);
            apiRequestJSON.put("projectExpectedDeliveryDate", expectedDeliveryDate);
            commonUtilService.postApi(apiRequestJSON, resourceRequest, commonUtilService.constantsUtil("Project"));

            ServiceContext serviceContext = new ServiceContext();
            serviceContext.setScopeGroupId(groupId);
            serviceContext.setUserId(userId);

            DLFolder gaursFolder=null;
			try {
				gaursFolder = dlFolderLocalService.getFolder(groupId, PARENT_FOLDER_ID, "Gaurs");
			} catch (PortalException e) {
			}

            DLFolder categoryFolder =null;
            try {
            	categoryFolder=  dlFolderLocalService.getFolder(groupId, gaursFolder.getFolderId(), projectCategory);  
			} catch (Exception e) {
			}

            DLFolder projectFolder =null;
            try {
            	projectFolder=dlFolderLocalService.getFolder(groupId, categoryFolder.getFolderId(), projectTitle);

			} catch (Exception e) {
			}

            if (projectFolder == null) {

                try {
					projectFolder = dlFolderLocalService.addFolder(
							String.valueOf(CounterLocalServiceUtil.increment()), userId, groupId, groupId, false,
					    categoryFolder.getFolderId(), projectTitle, projectTitle, false, serviceContext
					);
				} catch (PortalException e) {

				}
            }

            JSONArray defaultFolders = commonUtilService.defaultFolderJson();

            for (int i = 0; i < defaultFolders.length(); i++) {
                String folderName = defaultFolders.getString(i);

                DLFolder subFolder=null;
				try {
					subFolder = dlFolderLocalService.getFolder(groupId, projectFolder.getFolderId(), folderName);
				} catch (PortalException e) {
				}

                if (subFolder == null) {
                    try {
						dlFolderLocalService.addFolder(
								String.valueOf(CounterLocalServiceUtil.increment()), userId, groupId, groupId, false,
						    projectFolder.getFolderId(), folderName, folderName, false, serviceContext
						);

					} catch (PortalException e) {
					}
                }
            }
       
        return false;
    }
    @Reference
    private DLFolderLocalService dlFolderLocalService;

    @Reference
    private ComGaursCommonUtil commonUtilService;
}
