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

public class SearchFilterDataResourceCommand implements MVCResourceCommand {

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        String userName = ParamUtil.getString(resourceRequest, "userName").toLowerCase();
        String department = ParamUtil.getString(resourceRequest, "department").toLowerCase();
        String priority = ParamUtil.getString(resourceRequest, "priority").toLowerCase();
        String status = ParamUtil.getString(resourceRequest, "status").toLowerCase();
        String assignedTo = ParamUtil.getString(resourceRequest, "assignedTo").toLowerCase();
        String ticketId = ParamUtil.getString(resourceRequest, "ticketId").toLowerCase();

        JSONArray apiResponse = commonUtilService.getApi(resourceRequest, commonUtilService.constantsUtil("Ticket"));
        JSONArray filteredTickets = JSONFactoryUtil.createJSONArray();

        if (Validator.isNotNull(apiResponse)) {
            for (int i = 0; i < apiResponse.length(); i++) {
                JSONObject ticketObj = apiResponse.getJSONObject(i);

                String ticketUserName = ticketObj.getString("nameOfApplicant", "").toLowerCase();
                String ticketDepartment = ticketObj.getString("departmentName", "").toLowerCase();
                String ticketPriority = ticketObj.getString("priority", "").toLowerCase();
                String ticketStatus = ticketObj.getString("ticketStatus", "").toLowerCase();
                String ticketAssignedTo = ticketObj.getString("assignedTo", "").toLowerCase();
                String ticketReference = ticketObj.getString("referenceNumber", "").toLowerCase();

                if ((Validator.isNull(userName) || userName.equals(ticketUserName)) &&
                    (Validator.isNull(department) || department.equals(ticketDepartment)) &&
                    (Validator.isNull(priority) || priority.equals(ticketPriority)) &&
                    (Validator.isNull(status) || status.equals(ticketStatus)) &&
                    (Validator.isNull(assignedTo) || assignedTo.equals(ticketAssignedTo)) &&
                    (Validator.isNull(ticketId) || ticketId.equals(ticketReference))) {
                    
                    filteredTickets.put(ticketObj);
                }
            }
        }

        try (PrintWriter writer = resourceResponse.getWriter()) {
            writer.write(filteredTickets.toString());
        } catch (IOException e) {
            e.printStackTrace();
        }

        return false;
    }

    @Reference
    private ComGaursCommonUtil commonUtilService;
}
