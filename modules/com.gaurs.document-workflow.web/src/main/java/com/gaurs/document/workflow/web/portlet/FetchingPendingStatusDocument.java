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
                "mvc.command.name=/fetch/pending/Data"
        },
        service = MVCResourceCommand.class
)
public class FetchingPendingStatusDocument implements MVCResourceCommand {

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        long groupId = ParamUtil.getLong(resourceRequest, "groupId");
        String folderName = ParamUtil.getString(resourceRequest, "folderName");
        long applicationId = ParamUtil.getLong(resourceRequest, "applicationId");

        ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);

        // Fetch only pending documents from the workflow folder
        JSONArray pendingDocuments = GettingUploadDoccumentData.getPendingDocuments(themeDisplay, folderName, groupId, applicationId);
        System.out.println("-----pendingDocuments--------"+pendingDocuments);
        try {
            PrintWriter writer = resourceResponse.getWriter();
            writer.write(pendingDocuments.toString());
            writer.flush();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}
