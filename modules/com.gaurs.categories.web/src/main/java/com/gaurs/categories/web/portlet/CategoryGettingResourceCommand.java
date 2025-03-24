package com.gaurs.categories.web.portlet;

import com.gaurs.categories.web.constants.ComGaursCategoriesWebPortletKeys;
import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;

import java.io.IOException;
import java.io.PrintWriter;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComGaursCategoriesWebPortletKeys.COMGAURSCATEGORIESWEB,
		"mvc.command.name=/category/Getting/URL" }, service = MVCResourceCommand.class)
public class CategoryGettingResourceCommand implements MVCResourceCommand{

	
	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		
		JSONObject responseJSON = JSONFactoryUtil.createJSONObject();
		JSONArray api = commonUtilService.getApi(resourceRequest,commonUtilService.constantsUtil("categories"));
		System.out.println("api data is -------------"+api);
		responseJSON.put("jsonAray", api);
		PrintWriter writer = null;
		try {
			writer = resourceResponse.getWriter();
		} catch (IOException e) {
			e.printStackTrace();
		}
		writer.write(responseJSON.toString());
		writer.close();

		
		
		return false;
	}
	@Reference
	private ComGaursCommonUtil commonUtilService;
}
