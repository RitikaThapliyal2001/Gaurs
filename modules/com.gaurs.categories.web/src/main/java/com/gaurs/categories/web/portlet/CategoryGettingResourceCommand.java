package com.gaurs.categories.web.portlet;

import com.gaurs.categories.web.constants.ComGaursCategoriesWebPortletKeys;
import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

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
		
		
		 //Project Count
        JSONArray apiResponse = commonUtilService.getApi(resourceRequest,commonUtilService.constantsUtil("Project"));
	    
	    // Get category-wise unique project count
       JSONObject categoryWiseCounts = getCategoryWiseProjectCount(apiResponse);

		responseJSON.put("jsonAray", api);
		responseJSON.put("categoryCounts", categoryWiseCounts);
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
	
	  private JSONObject getCategoryWiseProjectCount(JSONArray apiResponse) {
		    Map<String, Set<String>> categoryProjectMap = new HashMap<>();

		    for (int i = 0; i < apiResponse.length(); i++) {
		        JSONObject project = apiResponse.getJSONObject(i);
		        String projectCategory = project.getString("projectCategory");
		        String projectTitle = project.getString("projectTitle");

		        // Ensure category exists in the map
		        categoryProjectMap.putIfAbsent(projectCategory, new HashSet<>());

		        // Add project title to the category (ensuring uniqueness within category)
		        categoryProjectMap.get(projectCategory).add(projectTitle);
		    }

		    // Convert map data to JSON
		    JSONObject categoryWiseCounts = JSONFactoryUtil.createJSONObject();
		    for (Map.Entry<String, Set<String>> entry : categoryProjectMap.entrySet()) {
		        categoryWiseCounts.put(entry.getKey(), entry.getValue().size());
		    }

		    return categoryWiseCounts;
		}
	  
	@Reference
	private ComGaursCommonUtil commonUtilService;
}
