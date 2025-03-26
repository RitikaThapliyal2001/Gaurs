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
import java.util.HashSet;
import java.util.Set;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComGaursTicketGenerationFormWebPortletKeys.COMGAURSTICKETGENERATIONFORMWEB,
		"mvc.command.name=/getting/distinct/Data" 
		}, 
service = MVCResourceCommand.class)
public class DistinctCatgeoryData implements MVCResourceCommand{

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		
		String fieldName=  ParamUtil.getString(resourceRequest, "fieldName");
		
		JSONObject responseJSON = JSONFactoryUtil.createJSONObject();
		JSONArray apiResponse = commonUtilService.getApi(resourceRequest,commonUtilService.constantsUtil("Ticket"));
	
		 JSONArray distinctFieldArray = JSONFactoryUtil.createJSONArray();
	        Set<String> distinctValues = new HashSet<>();

	        if (Validator.isNotNull(apiResponse)) {
	            for (int i = 0; i < apiResponse.length(); i++) {
	                JSONObject ticketObj = apiResponse.getJSONObject(i);
	                if (ticketObj.has(fieldName)) {
	                    String value = ticketObj.getString(fieldName);
	                    if (Validator.isNotNull(value)) {
	                        distinctValues.add(value);  // Only unique values
	                    }
	                }
	            }
	        }

	        // Convert Set to JSONArray
	        for (String value : distinctValues) {
	            distinctFieldArray.put(value);
	        }

	        responseJSON.put("data", distinctFieldArray);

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
	@Reference
	private ComGaursCommonUtil commonUtilService;
}
