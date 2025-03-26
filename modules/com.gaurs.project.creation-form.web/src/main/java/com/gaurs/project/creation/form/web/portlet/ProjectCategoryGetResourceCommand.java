package com.gaurs.project.creation.form.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.project.creation.form.web.constants.ComGaursProjectCreationFormWebPortletKeys;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;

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
        "javax.portlet.name=" + ComGaursProjectCreationFormWebPortletKeys.COMGAURSPROJECTCREATIONFORMWEB,
        "mvc.command.name=/project/category/get"
    },
    service = MVCResourceCommand.class
)
public class ProjectCategoryGetResourceCommand implements MVCResourceCommand {

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        JSONObject responseJSON = JSONFactoryUtil.createJSONObject();
        JSONArray api = commonUtilService.getApi(resourceRequest, commonUtilService.constantsUtil("categories"));

        // Filter only "Active" projectStatus
        JSONArray filteredArray = JSONFactoryUtil.createJSONArray();
        for (int i = 0; i < api.length(); i++) {
            JSONObject obj = api.getJSONObject(i);
            
            // Check if "projectStatus" exists and is "Active"
            if (obj.has("projectStatus") && "Active".equalsIgnoreCase(obj.getString("projectStatus"))) {
                filteredArray.put(obj);
            }
        }

        responseJSON.put("jsonArray", filteredArray);
        
        try (PrintWriter writer = resourceResponse.getWriter()) {
            writer.write(responseJSON.toString());
        } catch (IOException e) {
            e.printStackTrace();
        }
        
        return false;
    }

    @Reference
    private ComGaursCommonUtil commonUtilService;
}
