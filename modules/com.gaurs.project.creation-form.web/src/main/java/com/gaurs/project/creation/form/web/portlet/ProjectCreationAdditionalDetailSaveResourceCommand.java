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
	    immediate = true,
	    property = {
	        "javax.portlet.name=" + ComGaursProjectCreationFormWebPortletKeys.COMGAURSPROJECTCREATIONFORMWEB,
	        "mvc.command.name=/save/data/of/additional/detail"
	    },
	    service = MVCResourceCommand.class
	)
public class ProjectCreationAdditionalDetailSaveResourceCommand implements MVCResourceCommand {
    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {
            String apartmentType = ParamUtil.getString(resourceRequest, "apartmentType");
            String location = ParamUtil.getString(resourceRequest, "location");
            String totalNumberOfUnits = ParamUtil.getString(resourceRequest, "totalNumberOfUnits");
            String cost = ParamUtil.getString(resourceRequest, "cost");
            String totalNumberOfFloor = ParamUtil.getString(resourceRequest, "totalNumberOfFloor");
            String expectedDeliveryDate = ParamUtil.getString(resourceRequest, "expectedDeliveryDate");
            String projectTitle = ParamUtil.getString(resourceRequest, "projectTitle");
            String projectCategory = ParamUtil.getString(resourceRequest, "projectCategory");

            JSONObject apiRequestJSON = JSONFactoryUtil.createJSONObject();
            apiRequestJSON.put("apartmentType", apartmentType);
            apiRequestJSON.put("location", location);
            apiRequestJSON.put("totalNumberOfUnits", totalNumberOfUnits);
            apiRequestJSON.put("cost", cost);
            apiRequestJSON.put("totalNumberOfFloor", totalNumberOfFloor);
            apiRequestJSON.put("expectedDeliveryDate", expectedDeliveryDate);
            apiRequestJSON.put("projectTitle", projectTitle);
            apiRequestJSON.put("projectCategory", projectCategory);
            commonUtilService.postApi(apiRequestJSON, resourceRequest, commonUtilService.constantsUtil("projectAdditionalDetail"));
			return false;
    }
    @Reference
    private ComGaursCommonUtil commonUtilService;
}
