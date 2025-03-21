package com.gaurs.ticket.generation.form.web.portlet;
import com.gaur.common.util.api.constants.CommonsUtilApiPortletKeys;
import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.ticket.generation.form.web.constants.ComGaursTicketGenerationFormWebPortletKeys;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.security.SecureRandom;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.Validator;

import java.io.PrintWriter;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComGaursTicketGenerationFormWebPortletKeys.COMGAURSTICKETGENERATIONFORMWEB,
		"mvc.command.name=/ticket/generation/app" 
		}, 
service = MVCResourceCommand.class)

public class TicketGenerationResourceCommand implements MVCResourceCommand{

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
			
		String applicantName = ParamUtil.getString(resourceRequest, "applicantName");
		String departmentName = ParamUtil.getString(resourceRequest, "departmentName");
		String description = ParamUtil.getString(resourceRequest, "description");
		String referenceNumber = ParamUtil.getString(resourceRequest, "referenceNumber");
		System.out.println("Generated Number: " + referenceNumber);
		if (Validator.isNull(referenceNumber)) {
		SecureRandom random = new SecureRandom();
		int num = random.nextInt(10000);  
		referenceNumber = String.format("%04d", num); 
		}

		System.out.println("Generated Number: " + referenceNumber);
		
		  JSONObject apiRequestJSON = JSONFactoryUtil.createJSONObject();
          apiRequestJSON.put("nameOfApplicant", applicantName);
          apiRequestJSON.put("departmentName", departmentName);
          apiRequestJSON.put("description", description);
          apiRequestJSON.put("referenceNumber", referenceNumber);
          apiRequestJSON.put("priority", "Low");
          apiRequestJSON.put("ticketStatus", "Open");
         
          String result=null;
        result= commonUtilService.postApi(apiRequestJSON,CommonsUtilApiPortletKeys.TICKET_URL);
        
        JSONObject responseJSON = JSONFactoryUtil.createJSONObject();
        if(result.contains("Success")) {
        	try {
        		
                 responseJSON.put("applicantName",applicantName);
                 responseJSON.put("departmentName", departmentName);
                 responseJSON.put("referenceNumber", referenceNumber);
            

                 PrintWriter writer = resourceResponse.getWriter();
                 writer.write(responseJSON.toString());
                 writer.close();

        	}catch(Exception e) {}
        	
        	
        }
        	

		return false;
	}
	
	@Reference
	private ComGaursCommonUtil commonUtilService ;
	
	@Reference
	private CommonsUtilApiPortletKeys CommonsUtilApiPortletKeys ;
}
