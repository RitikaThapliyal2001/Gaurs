package com.gaurs.ticket.generation.form.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.ticket.generation.form.web.constants.ComGaursTicketGenerationFormWebPortletKeys;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.Validator;

import java.io.IOException;
import java.io.PrintWriter;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComGaursTicketGenerationFormWebPortletKeys.COMGAURSTICKETGENERATIONFORMWEB,
		"mvc.command.name=/getting/search/Data" 
		}, 
service = MVCResourceCommand.class)

public class SearchFilterDataResourceCommand implements MVCResourceCommand{

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		
		
		String userName = ParamUtil.getString(resourceRequest, "userName");
	    String department = ParamUtil.getString(resourceRequest, "department");
	    String priority = ParamUtil.getString(resourceRequest, "priority");
	    String status = ParamUtil.getString(resourceRequest, "status");
	    String assignedTo = ParamUtil.getString(resourceRequest, "assignedTo");
	    String ticketId = ParamUtil.getString(resourceRequest, "ticketId");

	    JSONArray apiResponse = commonUtilService.getApi(resourceRequest, commonUtilService.constantsUtil("Ticket"));
	    JSONArray filteredTickets = JSONFactoryUtil.createJSONArray();

	    if (Validator.isNotNull(apiResponse)) {
	        for (int i = 0; i < apiResponse.length(); i++) {
	            JSONObject ticketObj = apiResponse.getJSONObject(i);
	            if ( (Validator.isNull(userName) || userName.equals(ticketObj.getString("nameOfApplicant"))) &&
	                 (Validator.isNull(department) || department.equals(ticketObj.getString("departmentName"))) &&
	                 (Validator.isNull(priority) || priority.equals(ticketObj.getString("priority"))) &&
	                 (Validator.isNull(status) || status.equals(ticketObj.getString("ticketStatus"))) &&
	                 (Validator.isNull(assignedTo) || assignedTo.equals(ticketObj.getString("assignedTo"))) &&
	                 (Validator.isNull(ticketId) || ticketId.equals(ticketObj.getString("referenceNumber")))) {

	                filteredTickets.put(ticketObj);
	            }
	        }
	    }
	    
	    PrintWriter writer = null;
		try {
			writer = resourceResponse.getWriter();
		} catch (IOException e) {
			e.printStackTrace();
		}
        writer.write(filteredTickets.toString());
        writer.close();

	    return false;
	}
	@Reference
	private ComGaursCommonUtil commonUtilService;	
}
