package com.gaurs.project.creation.form.web.portlet;
import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.project.creation.form.web.constants.ComGaursProjectCreationFormWebPortletKeys;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.util.ParamUtil;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(
		immediate=true,
		property= {
				"javax.portlet.name=" + ComGaursProjectCreationFormWebPortletKeys.COMGAURSPROJECTCREATIONFORMWEB,
				 "mvc.command.name=/save/project/creation/form/detail"
		},
                  service=MVCResourceCommand.class
)
public class ProjectCreationResourceCommand implements MVCResourceCommand{
	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		String projectTitle = ParamUtil.getString(resourceRequest, "projectTitle");
		String projectDate = ParamUtil.getString(resourceRequest, "projectDate");
		String description = ParamUtil.getString(resourceRequest, "description");
		String projectCategory = ParamUtil.getString(resourceRequest, "projectCategory");
		String expectedDeliveryDate = ParamUtil.getString(resourceRequest, "expectedDeliveryDate");

		JSONObject apiRequestJSON = JSONFactoryUtil.createJSONObject();
		apiRequestJSON.put("projectTitle", projectTitle);
		apiRequestJSON.put("projectDate", projectDate);
		apiRequestJSON.put("description", description);
		apiRequestJSON.put("projectCategory", projectCategory);
		apiRequestJSON.put("projectExpectedDeliveryDate", expectedDeliveryDate);
		// Posting Data To Api
		commonUtilService.postApi(apiRequestJSON,resourceRequest,commonUtilService.constantsUtil("Project"));
		return false;
		
	}
	@Reference
	private ComGaursCommonUtil commonUtilService;
}
