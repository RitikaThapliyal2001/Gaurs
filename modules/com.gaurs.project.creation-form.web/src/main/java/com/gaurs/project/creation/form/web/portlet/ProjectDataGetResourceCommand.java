package com.gaurs.project.creation.form.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.project.creation.form.web.constants.ComGaursProjectCreationFormWebPortletKeys;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.model.Role;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.WebKeys;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComGaursProjectCreationFormWebPortletKeys.COMGAURSPROJECTCREATIONFORMWEB,
		"mvc.command.name=/project/data/get" }, service = MVCResourceCommand.class)
public class ProjectDataGetResourceCommand implements MVCResourceCommand {

	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {

		ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
		User currentUser = themeDisplay.getUser();

		List<Role> userRoles = currentUser.getRoles();

		boolean isGaurAdmin = false;

		for (Role role : userRoles) {
		    if ("Gaur Admin".equals(role.getName())) {
		        isGaurAdmin = true;
		        break;
		    }
		}

         String consultantType = getCustomField(currentUser, "Consultant Type");
		JSONObject responseJSON = JSONFactoryUtil.createJSONObject();
		JSONArray api = commonUtilService.getApi(resourceRequest, commonUtilService.constantsUtil("Project"));
		JSONArray jsonResponse = commonUtilService.getApi(resourceRequest,commonUtilService.constantsUtil("projectCreationAddUser"));
		responseJSON.put("isGaurAdmin", isGaurAdmin);
		responseJSON.put("consultantType", consultantType);
		responseJSON.put("jsonResponse", jsonResponse);
		responseJSON.put("jsonArray", api);
		try (PrintWriter writer = resourceResponse.getWriter()) {
			writer.write(responseJSON.toString());
		} catch (IOException e) {
		}
		return false;
	}
	
    private static String getCustomField(User user, String fieldName) {
        try {
            return (String) user.getExpandoBridge().getAttribute(fieldName);
        } catch (Exception e) {
            System.err.println("Error fetching custom field '" + fieldName + "' for user: " + user.getUserId());
            return null;
        }
    }

	@Reference
	private ComGaursCommonUtil commonUtilService;
}
