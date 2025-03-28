package com.gaurs.create.user.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.create.user.web.constants.ComGaursCreateUserWebPortletKeys;
import com.liferay.portal.kernel.exception.PortalException;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.util.Validator;

import java.io.IOException;
import java.util.List;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComGaursCreateUserWebPortletKeys.COMGAURSCREATEUSERWEB,
		"mvc.command.name=/getting/user/list", }, service = MVCResourceCommand.class)
public class UserListResourceCommand implements MVCResourceCommand {

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		JSONArray responseArray = JSONFactoryUtil.createJSONArray();
		List<User> users = UserLocalServiceUtil.getUsers(-1, -1);
		String departmentVal = "";
		String conTypeVal = "";
		JSONObject userMap = null;
		for (User user : users) {
			String userTypeCF = "User Type";
			userTypeCF = (String) user.getExpandoBridge().getAttribute(userTypeCF);
			if(!userTypeCF.equals("Gaurs User")) {
				continue;
			}
			String customFieldName = "Department";
			departmentVal = (String) user.getExpandoBridge().getAttribute(customFieldName);
			String consultantType = "Consultant Type";
			conTypeVal = (String) user.getExpandoBridge().getAttribute(consultantType);
			userMap = JSONFactoryUtil.createJSONObject();
			userMap.put("name", user.getFirstName() + " " + user.getLastName());
			userMap.put("department", Validator.isNotNull(departmentVal) ? departmentVal : "");
			userMap.put("jobTitle", user.getJobTitle());
			userMap.put("conTypeVal", Validator.isNotNull(conTypeVal) ? conTypeVal : "");
			try {
				userMap.put("jobTitle", user.getOrganizations());
			} catch (PortalException e) {
				userMap.put("jobTitle", "");
			}
			if (user.getUserGroups().size() > 0) {
				userMap.put("userGroup", user.getUserGroups());
			}
			if (user.getRoles().size() > 0) {
				userMap.put("role", user.getRoles());
			}
			userMap.put("email", user.getEmailAddress());
			userMap.put("userId", user.getUserId());
			
			responseArray.put(userMap);
		}
		JSONObject jsonFeed = JSONFactoryUtil.createJSONObject();

		try {
			jsonFeed.put("APP_DATA", responseArray);
			resourceResponse.setContentType("application/json");
			resourceResponse.getWriter().write(jsonFeed.toString());
		} catch (IOException e) {
		}
		return false;
	}

	@Reference
	ComGaursCommonUtil _commonUtilImpl;

}
