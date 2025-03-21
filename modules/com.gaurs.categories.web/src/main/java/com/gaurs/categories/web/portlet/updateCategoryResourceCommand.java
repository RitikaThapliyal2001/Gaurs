package com.gaurs.categories.web.portlet;

import com.gaurs.categories.web.constants.ComGaursCategoriesWebPortletKeys;
import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.util.HtmlUtil;
import com.liferay.portal.kernel.util.ParamUtil;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComGaursCategoriesWebPortletKeys.COMGAURSCATEGORIESWEB,
		"mvc.command.name=/update/Category" }, service = MVCResourceCommand.class)
public class updateCategoryResourceCommand implements MVCResourceCommand {

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		
		String title = HtmlUtil.unescape(ParamUtil.getString(resourceRequest, "category"));
		System.out.println("------title--------"+title);
		String description = HtmlUtil.unescape(ParamUtil.getString(resourceRequest, "description"));
		System.out.println("------description--------"+description);
		long id =ParamUtil.getLong(resourceRequest, "id");
		System.out.println("------id--------"+id);
		
		JSONObject apiRequestJSON = JSONFactoryUtil.createJSONObject();
		apiRequestJSON.put("category", title);
		apiRequestJSON.put("description", description);
		commonUtilService.patchApi(apiRequestJSON, id,resourceRequest);
		return false;
	}
	@Reference
	private ComGaursCommonUtil commonUtilService;
}
