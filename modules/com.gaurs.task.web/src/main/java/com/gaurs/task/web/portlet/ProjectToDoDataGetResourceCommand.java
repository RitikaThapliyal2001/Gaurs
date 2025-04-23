package com.gaurs.task.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.task.web.constants.ComGaursTaskWebPortletKeys;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactory;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.WebKeys;

import java.io.IOException;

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
            String loggedInUserName = themeDisplay.getUser().getFullName().trim();

            // Fetch all ToDo items from API
            JSONArray allTodos = commonUtilService.getApi(resourceRequest,
                    commonUtilService.constantsUtil("projectToDoUser"));
            System.out.println("All ToDos: " + allTodos);

            // Create new array to store matched ToDos
            JSONArray matchedTodos = jsonFactory.createJSONArray();

            // Loop through todos and match with logged-in user
            for (int i = 0; i < allTodos.length(); i++) {
                JSONObject todoItem = allTodos.getJSONObject(i);
                String assignTo = todoItem.getString("assignTo");

                // Print both names for debugging
                System.out.println("assignTo: '" + assignTo + "', loggedInUserName: '" + loggedInUserName + "'");

                if (assignTo != null && assignTo.trim().equalsIgnoreCase(loggedInUserName)) {
                    matchedTodos.put(todoItem);
                }
            }

            // Optional: Log matched items
            System.out.println("Matched ToDo items for: " + loggedInUserName);
            System.out.println(matchedTodos.toString());

            // Return matched todos as response
            resourceResponse.setContentType("application/json");
            resourceResponse.getWriter().write(matchedTodos.toString());

        } catch (IOException e) {
            e.printStackTrace();
            throw new PortletException("Error writing JSON response", e);
        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Reference
    private ComGaursCommonUtil commonUtilService;

    @Reference
    private JSONFactory jsonFactory;
}
