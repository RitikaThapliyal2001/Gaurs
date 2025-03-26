package com.gaurs.ticket.generation.form.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.ticket.generation.form.web.constants.ComGaursTicketGenerationFormWebPortletKeys;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.util.ParamUtil;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComGaursTicketGenerationFormWebPortletKeys.COMGAURSTICKETGENERATIONFORMWEB,
		"mvc.command.name=/ticket/update/Data" 
		}, 
service = MVCResourceCommand.class)
public class TicketGenerationUpdateDetailResourceCommand implements MVCResourceCommand{

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {

		
		String data = ParamUtil.getString(resourceRequest, "data");
		String fieldName = ParamUtil.getString(resourceRequest, "fieldName");
		long id =ParamUtil.getLong(resourceRequest, "id");
		
		JSONObject apiRequestJSON = JSONFactoryUtil.createJSONObject();
		apiRequestJSON.put(fieldName, data);
		commonUtilService.patchApi(apiRequestJSON, id,resourceRequest,commonUtilService.constantsUtil("Ticket"));
		return false;
	}
	@Reference
	private ComGaursCommonUtil commonUtilService;
}
