package com.gaurs.create.user.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.create.user.web.constants.ComGaursCreateUserWebPortletKeys;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;

import java.io.IOException;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComGaursCreateUserWebPortletKeys.COMGAURSCREATEUSERWEB,
		"mvc.command.name=/fetching/liferay/role", }, service = MVCResourceCommand.class)
public class FetchingRoleResourceCommand implements MVCResourceCommand {

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		System.out.println("CAlled-----------");
		JSONArray apiResponse = _commonUtilImpl.getApi(resourceRequest,_commonUtilImpl.constantsUtil("role"));
		System.out.println("CAlled-2----------");
		JSONObject rolesObject=JSONFactoryUtil.createJSONObject();
		JSONObject jsonFeed=JSONFactoryUtil.createJSONObject();
		JSONArray responseArray=JSONFactoryUtil.createJSONArray();
		System.out.println("apiResponse:"+apiResponse);
	    for (int i = 0; i < apiResponse.length(); i++) {
	    	rolesObject=JSONFactoryUtil.createJSONObject();
	        JSONObject project = apiResponse.getJSONObject(i);
	        System.out.println("project:"+project);
	        String roles = project.getString("role");
	        rolesObject.put("roles", roles);
	        responseArray.put(rolesObject);
	    }
		try {
			jsonFeed.put("APP_DATA", responseArray);
			resourceResponse.setContentType("application/json");
			resourceResponse.getWriter().write(jsonFeed.toString());
		} catch (IOException e) {
			e.printStackTrace();
		}
		return false;
	}

	@Reference
	ComGaursCommonUtil _commonUtilImpl;

}
