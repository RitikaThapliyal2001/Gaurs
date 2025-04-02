package com.gaurs.document.workflow.web.portlet;

import com.gaurs.document.util.GettingUploadDoccumentData;
import com.gaurs.document.workflow.web.constants.ComGaursDocumentWorkflowWebPortletKeys;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.WebKeys;

import java.io.PrintWriter;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;

@Component(
	    immediate = true,
	    property = {
	        "javax.portlet.name=" + ComGaursDocumentWorkflowWebPortletKeys.COMGAURSDOCUMENTWORKFLOWWEB,
	        "mvc.command.name=/fetch/document/Data"
	    },
	    service = MVCResourceCommand.class
	)
public class FetchingUploadedDocument implements MVCResourceCommand{

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		 ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
		
		    long groupId = ParamUtil.getLong(resourceRequest, "groupId");
	        long applicationId = ParamUtil.getLong(resourceRequest, "applicationId");
	        String folderName = ParamUtil.getString(resourceRequest, "folderName");

	        JSONArray documents = GettingUploadDoccumentData.getAllDocumentsInJSON(themeDisplay, folderName, groupId, applicationId);

	        try {
	            PrintWriter writer = resourceResponse.getWriter();
	            writer.write(documents.toString());
	            writer.flush();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		return false;
	}

}
