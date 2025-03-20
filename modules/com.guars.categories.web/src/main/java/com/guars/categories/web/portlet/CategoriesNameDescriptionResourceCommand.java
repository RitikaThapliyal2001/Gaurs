package com.guars.categories.web.portlet;

import com.guars.categories.web.constants.ComGuarsCategoriesWebPortletKeys;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.util.ParamUtil;

import java.io.PrintWriter;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;


@Component(
    immediate = true,
    property = {
        "javax.portlet.name=" + ComGuarsCategoriesWebPortletKeys.COMGUARSCATEGORIESWEB,
        "mvc.command.name=/add/Category"
    },
    service = MVCResourceCommand.class
)
public class CategoriesNameDescriptionResourceCommand implements MVCResourceCommand {

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {
        try {
            String requestBody = ParamUtil.getString(resourceRequest, "requestBody"); // Pure JSON ko extract karo
            JSONObject jsonObject = JSONFactoryUtil.createJSONObject(requestBody);

            String title = jsonObject.getString("title");
            String description = jsonObject.getString("description");

            JSONObject apiRequestJSON = JSONFactoryUtil.createJSONObject();
            apiRequestJSON.put("category", title);
            apiRequestJSON.put("description", description);

//            HttpResponse<String> response = Unirest.post("http://localhost:8080/o/c/categories/")
//                    .header("Accept", "application/json")
//                    .header("Content-Type", "application/json")
//                    .body(apiRequestJSON.toString())
//                    .asString();
//
//            JSONObject responseJSON = JSONFactoryUtil.createJSONObject();
//            responseJSON.put("status", response.getStatus());
//            responseJSON.put("responseBody", response.getBody());
     
            
            JSONObject responseJSON = JSONFactoryUtil.createJSONObject();
            responseJSON.put("message", "Category Added Successfully!");
            responseJSON.put("title", title);
            responseJSON.put("description", description);
       

            PrintWriter writer = resourceResponse.getWriter();
            writer.write(responseJSON.toString());
            writer.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}