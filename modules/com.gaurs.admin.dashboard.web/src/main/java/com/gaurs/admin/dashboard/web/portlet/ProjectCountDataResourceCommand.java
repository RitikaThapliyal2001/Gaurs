package com.gaurs.admin.dashboard.web.portlet;

import com.gaurs.admin.dashboard.web.constants.ComGaursAdminDashboardWebPortletKeys;
import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.util.Validator;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComGaursAdminDashboardWebPortletKeys.COMGAURSADMINDASHBOARDWEB,
		"mvc.command.name=/get/project/counts/data" 
		}, 
service = MVCResourceCommand.class)

public class ProjectCountDataResourceCommand implements MVCResourceCommand{

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		
	    JSONObject responseJSON = JSONFactoryUtil.createJSONObject();
	    JSONArray apiResponse = commonUtilService.getApi(resourceRequest,commonUtilService.constantsUtil("Project"));
	    
	    // Get category-wise unique project count
      //  JSONObject categoryWiseCounts = getCategoryWiseProjectCount(apiResponse);

	    // Get total projects count (considering duplicates across different categories)
	    int totalProjects = getTotalProjectCount(apiResponse);

	  
	    responseJSON.put("totalProjects", totalProjects);
	    responseJSON.put("internalConsultantCount", getConsultantCount("Internal Consultant"));
        responseJSON.put("externalConsultantCount", getConsultantCount("External Consultant"));
        
        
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
	    
	  private int getConsultantCount(String consultantType) {
	        int count = 0;
	        String consultantTypeKey = "Consultant Type";

	        List<User> users = UserLocalServiceUtil.getUsers(-1, -1);
	        for (User user : users) {
	            try {
	                String conTypeVal = (String) user.getExpandoBridge().getAttribute(consultantTypeKey);
	                if (Validator.isNotNull(conTypeVal) && conTypeVal.equalsIgnoreCase(consultantType)) {
	                    count++;
	                }
	            } catch (Exception e) {
	                e.printStackTrace(); 
	            }
	        }
	        return count;
	    }
	  
//	  private JSONObject getCategoryWiseProjectCount(JSONArray apiResponse) {
//		    Map<String, Set<String>> categoryProjectMap = new HashMap<>();
//
//		    for (int i = 0; i < apiResponse.length(); i++) {
//		        JSONObject project = apiResponse.getJSONObject(i);
//		        String projectCategory = project.getString("projectCategory");
//		        String projectTitle = project.getString("projectTitle");
//
//		        // Ensure category exists in the map
//		        categoryProjectMap.putIfAbsent(projectCategory, new HashSet<>());
//
//		        // Add project title to the category (ensuring uniqueness within category)
//		        categoryProjectMap.get(projectCategory).add(projectTitle);
//		    }
//
//		    // Convert map data to JSON
//		    JSONObject categoryWiseCounts = JSONFactoryUtil.createJSONObject();
//		    for (Map.Entry<String, Set<String>> entry : categoryProjectMap.entrySet()) {
//		        categoryWiseCounts.put(entry.getKey(), entry.getValue().size());
//		    }
//
//		    return categoryWiseCounts;
//		}

		
		private int getTotalProjectCount(JSONArray apiResponse) {
		    int totalProjects = 0;
		    Map<String, Set<String>> categoryProjectMap = new HashMap<>();

		    for (int i = 0; i < apiResponse.length(); i++) {
		        JSONObject project = apiResponse.getJSONObject(i);
		        String projectCategory = project.getString("projectCategory");
		        String projectTitle = project.getString("projectTitle");

		        categoryProjectMap.putIfAbsent(projectCategory, new HashSet<>());

		        if (categoryProjectMap.get(projectCategory).add(projectTitle)) {
		            totalProjects++;
		        }
		    }

		    return totalProjects;
		}
		
	 @Reference
	 private ComGaursCommonUtil commonUtilService;

}
