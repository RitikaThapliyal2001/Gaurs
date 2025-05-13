package com.gaurs.task.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.task.web.constants.ComGaursTaskWebPortletKeys;
import com.liferay.portal.kernel.exception.PortalException;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactory;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.model.Role;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.RoleLocalServiceUtil;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.WebKeys;

import java.io.IOException;
import java.util.List;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(
    immediate = true,
    property = {
        "javax.portlet.name=" + ComGaursTaskWebPortletKeys.COMGAURSTASKWEB,
        "mvc.command.name=/To/do/data/get"
    },
    service = MVCResourceCommand.class
)
public class ProjectToDoDataGetResourceCommand implements MVCResourceCommand {

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        try {
            // Get current logged-in user's full name
            ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
		    int page = ParamUtil.getInteger(resourceRequest, "page", 1);
		    int pageSize = 5;
            String loggedInUserName = themeDisplay.getUser().getFullName().trim();
            long userId = themeDisplay.getUser().getUserId();

            // Fetch all ToDo items from API
            JSONArray allTodos = commonUtilService.getApi(resourceRequest,commonUtilService.constantsUtil("projectToDoUser"));


            JSONArray matchedTodos = filterTodosAssignedToUser(allTodos, loggedInUserName,userId);
            JSONArray sortedTickets = sortTicketsDescending(matchedTodos);
		    JSONArray paginatedTickets = getPaginatedData(sortedTickets, page, pageSize);
		    
		    JSONObject responseJSON = jsonFactory.createJSONObject();
		    responseJSON.put("totalCount", matchedTodos.length());
		    responseJSON.put("totalPages", (int) Math.ceil((double) matchedTodos.length() / pageSize));
		    responseJSON.put("data", paginatedTickets);

            // Return matched todos as response
            resourceResponse.setContentType("application/json");
            resourceResponse.getWriter().write(responseJSON.toString());

        } catch (IOException e) {
            e.printStackTrace();
            throw new PortletException("Error writing JSON response", e);
        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    
    // Pagination logic
    private JSONArray getPaginatedData(JSONArray allTickets, int page, int pageSize) {
        int start = (page - 1) * pageSize;
        int end = Math.min(page * pageSize, allTickets.length());
        JSONArray paginatedData = JSONFactoryUtil.createJSONArray();

        for (int i = start; i < end; i++) {
            paginatedData.put(allTickets.get(i));  // Add the ticket to the paginated result
        }

        return paginatedData;
    }

	 // Method to sort tickets in descending order (latest first)
    private JSONArray sortTicketsDescending(JSONArray allTickets) {
        JSONArray sortedTickets = JSONFactoryUtil.createJSONArray();

        // Reverse the order of tickets
        for (int i = allTickets.length() - 1; i >= 0; i--) {
            sortedTickets.put(allTickets.get(i));
        }

        return sortedTickets;
    }
    
    private JSONArray filterTodosAssignedToUser(
            JSONArray allTodos, String loggedInUserName, long userId) throws PortalException {

        JSONArray matchedTodos = jsonFactory.createJSONArray();

        // Check if the user has the "Gaur Admin" role
        boolean isGaurAdmin = false;

        List<Role> userRoles = RoleLocalServiceUtil.getUserRoles(userId);
        for (Role role : userRoles) {
            if ("Gaur Admin".equalsIgnoreCase(role.getName())) {
                isGaurAdmin = true;
                break;
            }
        }

        // If user is Gaur Admin, return all todos
        if (isGaurAdmin) {
            return allTodos;
        }

        // Else, filter based on assigned user
        for (int i = 0; i < allTodos.length(); i++) {
            JSONObject todoItem = allTodos.getJSONObject(i);
            String assignTo = todoItem.getString("assignTo");
            if (assignTo != null && assignTo.trim().equalsIgnoreCase(loggedInUserName)) {
                matchedTodos.put(todoItem);
            }
        }

        return matchedTodos;
    }


    @Reference
    private ComGaursCommonUtil commonUtilService;

    @Reference
    private JSONFactory jsonFactory;
}
