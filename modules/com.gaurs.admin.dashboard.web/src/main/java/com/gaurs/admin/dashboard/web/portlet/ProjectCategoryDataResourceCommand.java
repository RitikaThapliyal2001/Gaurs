package com.gaurs.admin.dashboard.web.portlet;

import com.gaurs.admin.dashboard.web.constants.ComGaursAdminDashboardWebPortletKeys;
import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.util.Validator;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.Map;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComGaursAdminDashboardWebPortletKeys.COMGAURSADMINDASHBOARDWEB,
		"mvc.command.name=/get/project/category/data" 
		}, 
service = MVCResourceCommand.class)

public class ProjectCategoryDataResourceCommand implements MVCResourceCommand {

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		
		JSONObject responseJSON = JSONFactoryUtil.createJSONObject();
		JSONArray apiResponse = commonUtilService.getApi(resourceRequest,commonUtilService.constantsUtil("Project"));
		
		  JSONArray distinctCategoriesArray = JSONFactoryUtil.createJSONArray(); // Unique project categories
	        JSONArray categoryCountArray = JSONFactoryUtil.createJSONArray(); // Categories with project title count
	        Map<String, Integer> projectTitleCountMap = new HashMap<>(); // Map to store category and its projectTitle count

	        if (Validator.isNotNull(apiResponse)) {
	            for (int i = 0; i < apiResponse.length(); i++) {
	                JSONObject projectObj = apiResponse.getJSONObject(i);

	                if (projectObj.has("projectCategory") && projectObj.has("projectTitle")) {
	                    String projectCategory = projectObj.getString("projectCategory");

	                    if (Validator.isNotNull(projectCategory)) {
	                        // Count occurrences of projectTitle under each projectCategory
	                        projectTitleCountMap.put(projectCategory, projectTitleCountMap.getOrDefault(projectCategory, 0) + 1);
	                    }
	                }
	            }
	        }

	        // Convert project category counts to JSON format
	        for (String category : projectTitleCountMap.keySet()) {
	            distinctCategoriesArray.put(category);  // Unique project categories array

	            // Create JSON object for projectCategory & projectTitle count
	            JSONObject categoryObj = JSONFactoryUtil.createJSONObject();
	            categoryObj.put("projectCategory", category);
	            categoryObj.put("projectTitleCount", projectTitleCountMap.get(category));
	            categoryCountArray.put(categoryObj);
	        }

	        // Final JSON Response
	        responseJSON.put("projectCategories", distinctCategoriesArray);
	        responseJSON.put("categoryCounts", categoryCountArray);

	        // Send JSON response
	        try {
	            PrintWriter writer = resourceResponse.getWriter();
	            writer.write(responseJSON.toString());
	            writer.flush();
	        } catch (IOException e) {
	            throw new PortletException("Error writing JSON response", e);
	        }

	        return false;
	    }



	
	@Reference
	private ComGaursCommonUtil commonUtilService;
}
