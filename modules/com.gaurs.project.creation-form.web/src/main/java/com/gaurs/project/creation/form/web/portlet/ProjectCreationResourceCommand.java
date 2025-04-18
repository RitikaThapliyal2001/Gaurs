package com.gaurs.project.creation.form.web.portlet;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.JsonMappingException;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.ObjectReader;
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
import javax.portlet.PortletSession;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComGaursProjectCreationFormWebPortletKeys.COMGAURSPROJECTCREATIONFORMWEB,
		"mvc.command.name=/save/project/creation/form/detail" }, service = MVCResourceCommand.class)
public class ProjectCreationResourceCommand implements MVCResourceCommand {
	private static long PARENT_FOLDER_ID = DLFolderConstants.DEFAULT_PARENT_FOLDER_ID;

	@Override
	public synchronized  boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		JSONObject jsonFeed = JSONFactoryUtil.createJSONObject();
		JSONObject jsonOBJ = JSONFactoryUtil.createJSONObject();
		ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);

		themeDisplay.getScopeGroupId();
		long groupId = 0;
		groupId = themeDisplay.getScopeGroupId();
		long userId = PortalUtil.getUserId(resourceRequest);
		String projectTitle = ParamUtil.getString(resourceRequest, "projectTitle");
		String projectDate = ParamUtil.getString(resourceRequest, "projectDate");
		String description = ParamUtil.getString(resourceRequest, "description");
		String projectCategory = ParamUtil.getString(resourceRequest, "projectCategory");
		String expectedDeliveryDate = ParamUtil.getString(resourceRequest, "expectedDeliveryDate");
		JSONArray jsonResponse = commonUtilService.getApi(resourceRequest, commonUtilService.constantsUtil("Project"));
		boolean isDuplicate = false;
		// Create an ObjectMapper instance to parse JSON
		ObjectMapper objectMapper = new ObjectMapper();
		ObjectReader reader = objectMapper.reader();
		JsonNode project = null;
		// Iterate through the JSON array (assuming jsonResponse is a JSONArray)
		for (int i = 0; i < jsonResponse.length(); i++) {
			// Convert each project into a JsonNode
			JSONObject projectJson = jsonResponse.getJSONObject(i);
			try {
				project = reader.readTree(projectJson.toString());
			} catch (JsonMappingException e) {
			} catch (JsonProcessingException e) {
			}

			// Extract projectTitle from the JsonNode
			String projectTitle1 = project.path("projectTitle").asText(); // Get the 'projectTitle'
			String projectCategory1 = project.path("projectCategory").asText();
			// Log or output the project title (or do something else with it)
			System.out.println("Project Title: " + projectTitle1);
			if (projectTitle.equals(projectTitle1) && projectCategory.equals(projectCategory1)) {
				isDuplicate = true;
				break;
			}
		}
		JSONObject apiRequestJSON = JSONFactoryUtil.createJSONObject();
		if (isDuplicate) {
			apiRequestJSON.put("success", false);
			System.out.println("Project with the same title and category already exists.");
		} else {
			
			ServiceContext serviceContext = new ServiceContext();
			serviceContext.setScopeGroupId(groupId);
			serviceContext.setUserId(userId);

			DLFolder gaursFolder = null;
			try {
				gaursFolder = dlFolderLocalService.getFolder(groupId, PARENT_FOLDER_ID, "Gaurs");
			} catch (PortalException e) {
			}

			DLFolder categoryFolder = null;
			try {
				categoryFolder = dlFolderLocalService.getFolder(groupId, gaursFolder.getFolderId(), projectCategory);
			} catch (Exception e) {
			}

			DLFolder projectFolder = null;
			try {
				projectFolder = dlFolderLocalService.getFolder(groupId, categoryFolder.getFolderId(), projectTitle);

			} catch (Exception e) {
			}

			if (projectFolder == null) {

				try {
					projectFolder = dlFolderLocalService.addFolder(String.valueOf(CounterLocalServiceUtil.increment()),
							userId, groupId, groupId, false, categoryFolder.getFolderId(), projectTitle, projectTitle,
							false, serviceContext);
					commonUtilService.updateFolderPermissionGuest(projectFolder);
				} catch (PortalException e) {

				} catch (Exception e) {
				}
			}

			JSONArray defaultFolders = commonUtilService.defaultFolderJson();

			for (int i = 0; i < defaultFolders.length(); i++) {
				String folderName = defaultFolders.getString(i);

				DLFolder subFolder = null;
				try {
					subFolder = dlFolderLocalService.getFolder(groupId, projectFolder.getFolderId(), folderName);
				} catch (PortalException e) {
				}

				if (subFolder == null) {
					try {
						DLFolder folder = dlFolderLocalService.addFolder(String.valueOf(CounterLocalServiceUtil.increment()), userId,
								groupId, groupId, false, projectFolder.getFolderId(), folderName, folderName, false,
								serviceContext);
						commonUtilService.updateFolderPermissionGuest(folder);
					} catch (PortalException e) {
					} catch (Exception e) {
						e.printStackTrace();
					}
				}
			}
			// ✅ Store values in session
			PortletSession portletSession = resourceRequest.getPortletSession();
			portletSession.setAttribute("projectTitle", projectTitle);
			portletSession.setAttribute("projectDate", projectDate);
			portletSession.setAttribute("description", description);
			portletSession.setAttribute("projectCategory", projectCategory);
			portletSession.setAttribute("expectedDeliveryDate", expectedDeliveryDate);
			portletSession.setAttribute("projectFolderId", projectFolder.getFolderId());
						
			apiRequestJSON.put("projectTitle", projectTitle);
			apiRequestJSON.put("projectDate", projectDate);
			apiRequestJSON.put("description", description);
			apiRequestJSON.put("projectCategory", projectCategory);
			apiRequestJSON.put("projectExpectedDeliveryDate", expectedDeliveryDate);
			apiRequestJSON.put("projectFolderId", projectFolder.getFolderId());
			commonUtilService.postApi(apiRequestJSON, resourceRequest, commonUtilService.constantsUtil("Project"));
			jsonOBJ.put("projectTitle", projectTitle);
			jsonOBJ.put("projectDate", projectDate);
			jsonOBJ.put("description", description);
			jsonOBJ.put("projectCategory", projectCategory);
			jsonOBJ.put("expectedDeliveryDate", expectedDeliveryDate);
			jsonOBJ.put("folderId", projectFolder.getFolderId());
			jsonFeed.put("APP_DATA", jsonOBJ);
			
			resourceResponse.setContentType("application/json");
			try {
				resourceResponse.getWriter().write(jsonFeed.toString());
			} catch (java.io.IOException e) {
			}
		}
		return false;
	}

	@Reference
	private DLFolderLocalService dlFolderLocalService;

	@Reference
	private ComGaursCommonUtil commonUtilService;
}
