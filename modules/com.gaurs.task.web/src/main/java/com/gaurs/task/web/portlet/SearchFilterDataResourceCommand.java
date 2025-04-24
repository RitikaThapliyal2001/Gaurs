package com.gaurs.task.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.task.web.constants.ComGaursTaskWebPortletKeys;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.Validator;
import com.liferay.portal.kernel.util.WebKeys;

import java.io.IOException;
import java.io.PrintWriter;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(
	    immediate = true,
	    property = {
	        "javax.portlet.name=" + ComGaursTaskWebPortletKeys.COMGAURSTASKWEB,
	        "mvc.command.name=/search/task/"
	    },
	    service = MVCResourceCommand.class
	)

public class SearchFilterDataResourceCommand implements MVCResourceCommand {

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		
		  ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
	    	
	    	 JSONObject responseJSON = JSONFactoryUtil.createJSONObject();
	    	  int page = ParamUtil.getInteger(resourceRequest, "page", 1);  
	          int pageSize = 5;  
	          
	         String assignedTo = themeDisplay.getUser().getFullName();
	        String assignedByData = ParamUtil.getString(resourceRequest, "assignedTo").toLowerCase();
	        String priority = ParamUtil.getString(resourceRequest, "priority").toLowerCase();
	        String status = ParamUtil.getString(resourceRequest, "status").toLowerCase();

	        JSONArray apiResponse = commonUtilService.getApi(resourceRequest, commonUtilService.constantsUtil("projectToDoUser"));
	        JSONArray filteredTickets = JSONFactoryUtil.createJSONArray();

	        if (Validator.isNotNull(apiResponse)) {
	            for (int i = 0; i < apiResponse.length(); i++) {
	                JSONObject ticketObj = apiResponse.getJSONObject(i);

	               
	                String ticketPriority = ticketObj.getString("priority", "").toLowerCase();
	                String assignedBy = ticketObj.getString("assignedBy", "").toLowerCase();
	                String ticketStatus = ticketObj.getString("toDoStatus", "").toLowerCase();

	                if ((Validator.isNull(assignedByData) || assignedByData.equals(assignedBy)) &&
	                    (Validator.isNull(priority) || priority.equals(ticketPriority)) &&
	                    (Validator.isNull(status) || status.equals(ticketStatus))
	                    ) {
	                    
	                    filteredTickets.put(ticketObj);
	                }
	            }
	        }
	        

		    // Filter tickets based on assignedTo
		    JSONArray filterTicketsByAssigned = filterTicketsByAssignedTo(filteredTickets, assignedTo);
		    
	        // Sort the tickets in descending order (latest first)
	        JSONArray sortedTickets = sortTicketsDescending(filterTicketsByAssigned);

	        // Get paginated tickets based on the sorted array
	        JSONArray paginatedTickets = getPaginatedData(sortedTickets, page, pageSize);

	        // Prepare response JSON
	        responseJSON.put("jsonAray", paginatedTickets);
	        responseJSON.put("totalPages", (int) Math.ceil((double) filterTicketsByAssigned.length() / pageSize));  // Total pages
	        responseJSON.put("totalEntries", filterTicketsByAssigned.length());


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
	 
		// Method to filter tickets based on assignedTo
		private JSONArray filterTicketsByAssignedTo(JSONArray allTickets, String assignedTo) {
		    JSONArray filteredTickets = JSONFactoryUtil.createJSONArray();

		    for (int i = 0; i < allTickets.length(); i++) {
		        JSONObject ticket = allTickets.getJSONObject(i);
		        String ticketAssignedTo = ticket.getString("assignTo", ""); 
		        String ticketStatus = ticket.getString("toDoStatus", "");   

		        // Condition: Match assignedTo & Exclude Resolved Tickets
		        if (assignedTo.equals(ticketAssignedTo) && !ticketStatus.equalsIgnoreCase("Resolved")) {
		            filteredTickets.put(ticket);
		        }
		    }

		    return filteredTickets;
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

	    @Reference
	    private ComGaursCommonUtil commonUtilService;
	}
