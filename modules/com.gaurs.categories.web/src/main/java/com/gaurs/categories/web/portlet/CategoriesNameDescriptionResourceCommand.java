package com.gaurs.categories.web.portlet;

import com.gaurs.categories.web.constants.ComGaursCategoriesWebPortletKeys;
import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.util.HtmlUtil;
import com.liferay.portal.kernel.util.ParamUtil;

import java.io.PrintWriter;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;


@Component(
    immediate = true,
    property = {
        "javax.portlet.name=" + ComGaursCategoriesWebPortletKeys.COMGAURSCATEGORIESWEB,
        "mvc.command.name=/add/Category"
    },
    service = MVCResourceCommand.class
)
public class CategoriesNameDescriptionResourceCommand implements MVCResourceCommand {

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {
        try {

            String title = HtmlUtil.unescape(ParamUtil.getString(resourceRequest, "title"));
            System.out.println("title----------"+title);
            String description = HtmlUtil.unescape(ParamUtil.getString(resourceRequest, "description"));
            System.out.println("description----------"+description);

            JSONObject apiRequestJSON = JSONFactoryUtil.createJSONObject();
            apiRequestJSON.put("category", title);
            apiRequestJSON.put("description", description);

           commonUtilService.postApi(apiRequestJSON);
           System.out.println("apiRequestJSON----------"+apiRequestJSON);
            
            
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
    @Reference
	private ComGaursCommonUtil commonUtilService ;
}