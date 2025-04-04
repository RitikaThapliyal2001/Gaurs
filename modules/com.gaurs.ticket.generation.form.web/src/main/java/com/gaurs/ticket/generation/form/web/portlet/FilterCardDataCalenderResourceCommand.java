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
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
        "javax.portlet.name=" + ComGaursTicketGenerationFormWebPortletKeys.COMGAURSTICKETGENERATIONFORMWEB,
        "mvc.command.name=/filter/ticket/calender/search/Data"
    }, 
    service = MVCResourceCommand.class)
public class FilterCardDataCalenderResourceCommand implements MVCResourceCommand {

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        JSONObject responseJSON = JSONFactoryUtil.createJSONObject();
        int page = ParamUtil.getInteger(resourceRequest, "page", 1);  
        int pageSize = 5;  

        // Fetch Date Range from Request
        String startDateStr = ParamUtil.getString(resourceRequest, "startDate", "");
        String endDateStr = ParamUtil.getString(resourceRequest, "endDate", "");

        Date startDate = parseDate(startDateStr);
        Date endDate = parseDate(endDateStr);

        // Fetch all tickets
        JSONArray allTickets = commonUtilService.getApi(resourceRequest, commonUtilService.constantsUtil("Ticket"));

        // Filter tickets based on date range
        JSONArray filteredTickets = filterTicketsByDate(allTickets, startDate, endDate);

        // Sort the tickets in descending order (latest first)
        JSONArray sortedTickets = sortTicketsDescending(filteredTickets);

        // Get paginated tickets based on the sorted array
        JSONArray paginatedTickets = getPaginatedData(sortedTickets, page, pageSize);

        // Prepare response JSON
        responseJSON.put("jsonAray", paginatedTickets);
        responseJSON.put("totalPages", (int) Math.ceil((double) filteredTickets.length() / pageSize));  
        responseJSON.put("totalEntries", filteredTickets.length());
        responseJSON.put("userNames", getUserList());

        // Send the response
        try (PrintWriter writer = resourceResponse.getWriter()) {
            writer.write(responseJSON.toString());
        } catch (IOException e) {
            e.printStackTrace();
        }

        return false;
    }

    // Method to filter tickets by date range
    private JSONArray filterTicketsByDate(JSONArray allTickets, Date startDate, Date endDate) {
        JSONArray filteredTickets = JSONFactoryUtil.createJSONArray();
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

        for (int i = 0; i < allTickets.length(); i++) {
            JSONObject ticket = allTickets.getJSONObject(i);
            String ticketDateStr = ticket.getString("dateCreated");

            try {
                Date ticketDate = sdf.parse(ticketDateStr);
                if ((startDate == null || !ticketDate.before(startDate)) &&
                    (endDate == null || !ticketDate.after(endDate))) {
                    filteredTickets.put(ticket);
                }
            } catch (ParseException e) {
                e.printStackTrace();
            }
        }
        return filteredTickets;
    }

    // Convert String to Date
    private Date parseDate(String dateStr) {
        if (dateStr.isEmpty()) return null;
        try {
            return new SimpleDateFormat("yyyy-MM-dd").parse(dateStr);
        } catch (ParseException e) {
            e.printStackTrace();
            return null;
        }
    }

    // Method to sort tickets in descending order (latest first)
    private JSONArray sortTicketsDescending(JSONArray allTickets) {
        JSONArray sortedTickets = JSONFactoryUtil.createJSONArray();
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
            paginatedData.put(allTickets.get(i));  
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
