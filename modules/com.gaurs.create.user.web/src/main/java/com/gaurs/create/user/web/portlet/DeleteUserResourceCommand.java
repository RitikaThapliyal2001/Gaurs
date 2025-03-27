package com.gaurs.create.user.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.create.user.web.constants.ComGaursCreateUserWebPortletKeys;
import com.liferay.portal.kernel.dao.orm.QueryUtil;
import com.liferay.portal.kernel.exception.PortalException;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.model.Role;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.RoleLocalServiceUtil;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.util.ParamUtil;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComGaursCreateUserWebPortletKeys.COMGAURSCREATEUSERWEB,
		"mvc.command.name=/delete/user", }, service = MVCResourceCommand.class)
public class DeleteUserResourceCommand implements MVCResourceCommand {

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		String userId = ParamUtil.getString(resourceRequest, "deleteUserId");
		System.out.println("USER ID-----"+userId);
		JSONObject jsonFeed = JSONFactoryUtil.createJSONObject();
		try {
			UserLocalServiceUtil.deleteUser(Long.valueOf(userId));
			jsonFeed.put("status","0") ;
		} catch (Exception e) {
			e.printStackTrace();
			jsonFeed.put("status","1") ;
		}

		ResourceResponse resourceResponse1 = (ResourceResponse) resourceResponse;
		resourceResponse1.setContentType("application/json");
		PrintWriter writer = null;
		try {
			writer = resourceResponse1.getWriter();
		} catch (IOException e) {
		}
		writer.write(jsonFeed.toString());
		writer.close();
		return false;
	}

	@Reference
	ComGaursCommonUtil _commonUtilImpl;

}
