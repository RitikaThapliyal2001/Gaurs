package com.gaurs.project.creation.form.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.project.creation.form.web.constants.ComGaursProjectCreationFormWebPortletKeys;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.util.ParamUtil;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComGaursProjectCreationFormWebPortletKeys.COMGAURSPROJECTCREATIONFORMWEB,
		"mvc.command.name=/delete/user" }, service = MVCResourceCommand.class)

public class ProjectUserDataDeleteResourceCommand  implements MVCResourceCommand{

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		
		long id = ParamUtil.getLong(resourceRequest, "deleteUserId");
		System.out.println("Deleting category with ID: " + id);
		commonUtilService.deleteApi(id, resourceRequest, commonUtilService.constantsUtil("projectCreationAddUser"));
		
	
		return false;
	}
	
	@Reference
	private ComGaursCommonUtil commonUtilService;
	
}
