package com.gaurs.ticket.generation.form.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.ticket.generation.form.web.constants.ComGaursTicketGenerationFormWebPortletKeys;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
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
        "javax.portlet.name=" + ComGaursTicketGenerationFormWebPortletKeys.COMGAURSTICKETGENERATIONFORMWEB,
        "mvc.command.name=/ticket/detail/getting"
    }, 
    service = MVCResourceCommand.class)
public class TicketGenerationDetailDataResourceCommand implements MVCResourceCommand {

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        JSONObject responseJSON = JSONFactoryUtil.createJSONObject();
        int page = ParamUtil.getInteger(resourceRequest, "page", 1);  
        int pageSize = 5;  

        // Fetch all tickets
        JSONArray allTickets = commonUtilService.getApi(resourceRequest, commonUtilService.constantsUtil("Ticket"));

        // Sort the tickets in descending order (latest first)
        JSONArray sortedTickets = sortTicketsDescending(allTickets);

        // Get paginated tickets based on the sorted array
        JSONArray paginatedTickets = getPaginatedData(sortedTickets, page, pageSize);

        // Prepare response JSON
        responseJSON.put("jsonAray", paginatedTickets);
        responseJSON.put("totalPages", (int) Math.ceil((double) allTickets.length() / pageSize));  // Total pages
        responseJSON.put("totalEntries", allTickets.length());
        responseJSON.put("userNames", getUserList());
        

        // Send the response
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

    // Method to sort tickets in descending order (latest first)
    private JSONArray sortTicketsDescending(JSONArray allTickets) {
        JSONArray sortedTickets = JSONFactoryUtil.createJSONArray();

        // Reverse the order of tickets
        for (int i = allTickets.length() - 1; i >= 0; i--) {
            sortedTickets.put(allTickets.get(i));
        }

        return sortedTickets;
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

    private JSONArray getUserList() {
        JSONArray responseArray = JSONFactoryUtil.createJSONArray();
        List<User> users = UserLocalServiceUtil.getUsers(-1, -1);

        for (User user : users) {
            String userTypeCF = "User Type";
            userTypeCF = (String) user.getExpandoBridge().getAttribute(userTypeCF);
            if (!"Gaurs User".equals(userTypeCF)) {
                continue;
            }

            JSONObject userMap = JSONFactoryUtil.createJSONObject();
            userMap.put("name", user.getFirstName() + " " + user.getLastName());
            responseArray.put(userMap);
        }
        return responseArray;
    }
    @Reference
    private ComGaursCommonUtil commonUtilService;
}
