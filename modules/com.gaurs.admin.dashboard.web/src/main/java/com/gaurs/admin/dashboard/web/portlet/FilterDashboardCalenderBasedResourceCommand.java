package com.gaurs.admin.dashboard.web.portlet;

import com.gaurs.admin.dashboard.web.constants.ComGaursAdminDashboardWebPortletKeys;
import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.Validator;

import java.io.IOException;
import java.io.PrintWriter;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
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

@Component(
    immediate = true, 
    property = {
        "javax.portlet.name=" + ComGaursAdminDashboardWebPortletKeys.COMGAURSADMINDASHBOARDWEB,
        "mvc.command.name=/filter/dashboard/calender/data"
    }, 
    service = MVCResourceCommand.class
)
public class FilterDashboardCalenderBasedResourceCommand implements MVCResourceCommand {

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        JSONObject responseJSON = JSONFactoryUtil.createJSONObject();

        String startDate = ParamUtil.getString(resourceRequest, "startDate", "");
        String endDate = ParamUtil.getString(resourceRequest, "endDate", "");

        // Fetch latest 4 ticket data based on date filters
        JSONArray ticketData = getTicketData(resourceRequest, startDate, endDate);
	    // Get category-wise unique project count based on date filters
        JSONObject categoryWiseCounts = getCategoryWiseProjectCount(resourceRequest, startDate, endDate);
        
        int totalProjects = getTotalProjectCount(resourceRequest, startDate, endDate);

        
        
        responseJSON.put("ticketData", ticketData);
        responseJSON.put("categoryWiseCounts", categoryWiseCounts);
        responseJSON.put("totalProjects", totalProjects);
        responseJSON.put("internalConsultantCount", getConsultantCount("Internal Consultant",startDate,endDate));
        responseJSON.put("externalConsultantCount", getConsultantCount("External Consultant",startDate,endDate));
        

        try (PrintWriter writer = resourceResponse.getWriter()) {
            writer.write(responseJSON.toString());
        } catch (IOException e) {
            e.printStackTrace();
        }

        return false;
    }

    private JSONArray getTicketData(ResourceRequest resourceRequest, String startDate, String endDate) {
    	  JSONArray allTickets = commonUtilService.getApi(resourceRequest, commonUtilService.constantsUtil("Ticket"));
    	  JSONArray filteredTickets = JSONFactoryUtil.createJSONArray();
    	    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

    	    try {
    	        Date start = sdf.parse(startDate);
    	        Date end = sdf.parse(endDate);

    	        List<JSONObject> sortedList = new ArrayList<>();

    	        // Filter tickets based on the date range
    	        for (int i = 0; i < allTickets.length(); i++) {
    	            JSONObject ticket = allTickets.getJSONObject(i);
    	            String createdDateStr = ticket.getString("dateCreated"); // Assuming format is "yyyy-MM-dd"
    	            Date createdDate = sdf.parse(createdDateStr);

    	            if ((createdDate.equals(start) || createdDate.after(start)) && (createdDate.equals(end) || createdDate.before(end))) {
    	                sortedList.add(ticket);
    	            }
    	        }

    	        // Sort the filtered tickets in descending order (latest first)
    	        sortedList.sort((t1, t2) -> {
    	            try {
    	                Date d1 = sdf.parse(t1.getString("dateCreated"));
    	                Date d2 = sdf.parse(t2.getString("dateCreated"));
    	                return d2.compareTo(d1); // Descending order
    	            } catch (ParseException e) {
    	                e.printStackTrace();
    	                return 0;
    	            }
    	        });

    	        // Pick the latest 4 tickets
    	        for (int i = 0; i < Math.min(4, sortedList.size()); i++) {
    	            filteredTickets.put(sortedList.get(i));
    	        }

    	    } catch (ParseException e) {
    	        e.printStackTrace();
    	    }

    	    return filteredTickets;
    	}
    
    
    private JSONObject getCategoryWiseProjectCount(ResourceRequest resourceRequest, String startDate, String endDate) {
        Map<String, Set<String>> categoryProjectMap = new HashMap<>();
        JSONArray apiResponse = commonUtilService.getApi(resourceRequest, commonUtilService.constantsUtil("Project"));

        JSONArray distinctCategoriesArray = JSONFactoryUtil.createJSONArray(); // Unique project categories
        JSONArray categoryCountArray = JSONFactoryUtil.createJSONArray(); // Categories with project title count
        Map<String, Integer> projectTitleCountMap = new HashMap<>(); // Map to store category and its projectTitle count

        if (Validator.isNotNull(apiResponse)) {
            for (int i = 0; i < apiResponse.length(); i++) {
                JSONObject projectObj = apiResponse.getJSONObject(i);

                if (projectObj.has("projectCategory") && projectObj.has("projectTitle") && projectObj.has("dateCreated")) {
                    String projectCategory = projectObj.getString("projectCategory");
                    String projectTitle = projectObj.getString("projectTitle");
                    String projectDate = projectObj.getString("dateCreated"); // Assuming date format is "yyyy-MM-dd"

                    // Check if project falls within the given date range
                    if (isWithinDateRange(projectDate, startDate, endDate)) {
                        // Count occurrences of projectTitle under each projectCategory
                        projectTitleCountMap.put(projectCategory, projectTitleCountMap.getOrDefault(projectCategory, 0) + 1);

                        // Check if the project category is already in the distinctCategoriesArray
                        boolean isCategoryExists = false;
                        for (int j = 0; j < distinctCategoriesArray.length(); j++) {
                            if (distinctCategoriesArray.getString(j).equals(projectCategory)) {
                                isCategoryExists = true;
                                break;
                            }
                        }

                        if (!isCategoryExists) {
                            distinctCategoriesArray.put(projectCategory);
                        }

                        // Add project title to categoryProjectMap
                        categoryProjectMap.putIfAbsent(projectCategory, new HashSet<>());
                        categoryProjectMap.get(projectCategory).add(projectTitle);
                    }
                }
            }
        }

        // Convert project category counts to JSON format
        for (String category : projectTitleCountMap.keySet()) {
            // Create JSON object for projectCategory & projectTitle count
            JSONObject categoryObj = JSONFactoryUtil.createJSONObject();
            categoryObj.put("projectCategory", category);
            categoryObj.put("projectTitleCount", projectTitleCountMap.get(category));
            categoryCountArray.put(categoryObj);
        }

        // Prepare the final response
        JSONObject result = JSONFactoryUtil.createJSONObject();
        result.put("distinctCategories", distinctCategoriesArray);
        result.put("categoryCounts", categoryCountArray);

        return result;
    }


    /**
     * Helper method to check if the given project date falls within the specified range.
     */
    private boolean isWithinDateRange(String projectDate, String startDate, String endDate) {
        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date project = sdf.parse(projectDate);
            Date start = sdf.parse(startDate);
            Date end = sdf.parse(endDate);

            return (project.equals(start) || project.after(start)) && (project.equals(end) || project.before(end));
        } catch (ParseException e) {
            e.printStackTrace();
            return false; // Return false if parsing fails
        }
    }
    
    
    private int getConsultantCount(String consultantType, String startDate, String endDate) {
        int count = 0;
        String consultantTypeKey = "Consultant Type";

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        Date start, end;

        try {
            start = sdf.parse(startDate);
            Calendar cal = Calendar.getInstance();
            cal.setTime(sdf.parse(endDate));
            cal.set(Calendar.HOUR_OF_DAY, 23);
            cal.set(Calendar.MINUTE, 59);
            cal.set(Calendar.SECOND, 59);
            cal.set(Calendar.MILLISECOND, 999);
            end = cal.getTime();
        } catch (ParseException e) {
            e.printStackTrace();
            return 0; // Return 0 if date parsing fails
        }

        List<User> users = UserLocalServiceUtil.getUsers(-1, -1);
        for (User user : users) {
            try {
                String conTypeVal = (String) user.getExpandoBridge().getAttribute(consultantTypeKey);
                Date userCreateDate = user.getCreateDate();

                // Check if consultant type matches and falls within the date range
                if (Validator.isNotNull(conTypeVal) && conTypeVal.equalsIgnoreCase(consultantType)
                    && (userCreateDate.equals(start) || userCreateDate.after(start))
                    && (userCreateDate.equals(end) || userCreateDate.before(end))) {
                    count++;
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return count;
    }
    
    
    private int getTotalProjectCount(ResourceRequest resourceRequest, String startDate, String endDate) {
    	
    	JSONArray apiResponse = commonUtilService.getApi(resourceRequest,commonUtilService.constantsUtil("Project"));
        int totalProjects = 0;
        Map<String, Set<String>> categoryProjectMap = new HashMap<>();

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        Date start, end;

        try {
            start = sdf.parse(startDate);
            end = sdf.parse(endDate);
        } catch (ParseException e) {
            e.printStackTrace();
            return 0; // Return 0 if date parsing fails
        }

        for (int i = 0; i < apiResponse.length(); i++) {
            JSONObject project = apiResponse.getJSONObject(i);
            String projectCategory = project.getString("projectCategory");
            String projectTitle = project.getString("projectTitle");
            String projectDate = project.getString("dateCreated"); // Assuming date format is "yyyy-MM-dd"

            try {
                Date projectCreatedDate = sdf.parse(projectDate);

                // Check if project falls within the date range
                if ((projectCreatedDate.equals(start) || projectCreatedDate.after(start)) &&
                    (projectCreatedDate.equals(end) || projectCreatedDate.before(end))) {
                    
                    categoryProjectMap.putIfAbsent(projectCategory, new HashSet<>());

                    if (categoryProjectMap.get(projectCategory).add(projectTitle)) {
                        totalProjects++;
                    }
                }
            } catch (ParseException e) {
                e.printStackTrace();
            }
        }

        return totalProjects;
    }




    @Reference
    private ComGaursCommonUtil commonUtilService;
}
