package com.gaurs.document.workflow.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.document.workflow.web.constants.ComGaursDocumentWorkflowWebPortletKeys;
import com.liferay.document.library.kernel.model.DLFileEntry;
import com.liferay.document.library.kernel.model.DLFileVersion;
import com.liferay.document.library.kernel.service.DLFileEntryLocalService;
import com.liferay.document.library.kernel.service.DLFileVersionLocalService;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.ServiceContext;
import com.liferay.portal.kernel.service.UserLocalService;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.StringUtil;
import com.liferay.portal.kernel.util.Validator;
import com.liferay.portal.kernel.util.WebKeys;
import com.liferay.portal.kernel.workflow.WorkflowConstants;

import java.io.Serializable;
import java.util.HashMap;
import java.util.Map;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(
        immediate = true,
        property = {
                "javax.portlet.name=" + ComGaursDocumentWorkflowWebPortletKeys.COMGAURSDOCUMENTWORKFLOWWEB,
                "mvc.command.name=/update/pending/status"
        },
        service = MVCResourceCommand.class
)
public class UpdateDocumentPendingStatusResourceCommand implements MVCResourceCommand {
	private static Log _log = LogFactoryUtil.getLog(UpdateDocumentPendingStatusResourceCommand.class.getName());

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
	        throws PortletException {
		ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
	    long fileEntryId = ParamUtil.getLong(resourceRequest, "fileEntryId");
	    String action = ParamUtil.getString(resourceRequest, "action");

	    JSONObject responseJSON = JSONFactoryUtil.createJSONObject();

	    String documentTitle="";
	    String documentStatus="";
	    String uploadedByUserName="";
	    String uploaderEmail ="";
	    try {
	        System.out.println("fileEntryId: " + fileEntryId);
	        System.out.println("action: " + action);

	        DLFileEntry fileEntry = _dlFileEntryLocalService.getDLFileEntry(fileEntryId);

	        if (fileEntry != null) {
	            System.out.println("fileEntry found: " + fileEntry.getTitle());
	             documentTitle = fileEntry.getTitle();
	             uploadedByUserName = fileEntry.getUserName();


	            // Fetch latest file version
	            DLFileVersion latestFileVersion = _dlFileVersionLocalService.getLatestFileVersion(fileEntry.getFileEntryId(), false);
	            if (latestFileVersion == null) {
	                responseJSON.put("status", "error");
	                responseJSON.put("message", "No latest file version found for FileEntry ID: " + fileEntry.getFileEntryId());
	                return false;
	            }

	            long fileVersionId = latestFileVersion.getFileVersionId();
	            System.out.println("Latest File Version ID: " + fileVersionId);

	            // Get userId correctly
	            long userId = fileEntry.getUserId(); 
	            User uploaderUser = _userLocalService.getUser(userId); 
	            uploaderEmail = uploaderUser.getEmailAddress(); 

	            // Create ServiceContext
	            ServiceContext serviceContext = new ServiceContext();
	            serviceContext.setCompanyId(fileEntry.getCompanyId());
	            serviceContext.setScopeGroupId(fileEntry.getGroupId());
	            serviceContext.setUserId(userId); //  Ensure correct User ID

	            System.out.println("User ID: " + userId);

	            int status;
	            if ("approve".equalsIgnoreCase(action)) {
	                status = WorkflowConstants.STATUS_APPROVED;
	            } else if ("reject".equalsIgnoreCase(action)) {
	                status = WorkflowConstants.STATUS_DENIED;
	            } else {
	                throw new IllegalArgumentException("Invalid action: " + action);
	            }
	            
	            if(status==0) {
	            	documentStatus="Approved";
	            }else if(status==4) {
	            	documentStatus="Rejected";
	            }

	            // Prepare Workflow Context
	            Map<String, Serializable> workflowContext = new HashMap<>();
	            workflowContext.put(WorkflowConstants.CONTEXT_ENTRY_CLASS_NAME, DLFileEntry.class.getName());
	            workflowContext.put(WorkflowConstants.CONTEXT_ENTRY_CLASS_PK, String.valueOf(fileVersionId)); 
	            workflowContext.put(WorkflowConstants.CONTEXT_USER_ID, userId); //  Ensures correct User ID

	            // Update document workflow status
	            _dlFileEntryLocalService.updateStatus(userId, fileVersionId, status, serviceContext, workflowContext);

	            responseJSON.put("status", "success");
	            responseJSON.put("message", "Document " + action + "d successfully!");
	        } else {
	            responseJSON.put("status", "error");
	            responseJSON.put("message", "FileEntry not found!");
	        }

	    } catch (Exception e) {
	        System.out.println("Error: " + e.getMessage());
	        e.printStackTrace();
	        responseJSON.put("status", "error");
	        responseJSON.put("message", "Error updating document status: " + e.getMessage());
	    }

	    String templateFromJournalArticle = comGaursCommonUtil
				.getTemplateFromJournalArticle(themeDisplay.getScopeGroupId(), "Notification About Status of Document");
		if (Validator.isNotNull(templateFromJournalArticle)) {
			templateFromJournalArticle = StringUtil.replace(templateFromJournalArticle,
					new String[] {"[$Username$]","[$documentTitle$]","[$status$]"},
					new String[] {uploadedByUserName,documentTitle,documentStatus});
			comGaursCommonUtil.sendMailToUsers("Gaurs Admin",
					"atulk7670@gmail.com",uploaderEmail, templateFromJournalArticle);
			 _log.info("Mail Sent To Address ----------------" + themeDisplay.getUser().getEmailAddress());
		}


	    try {
	        resourceResponse.getWriter().write(responseJSON.toString());
	    } catch (Exception e) {
	        throw new PortletException("Error writing JSON response", e);
	    }

	    return false;
	}

    @Reference
    private DLFileEntryLocalService _dlFileEntryLocalService;
    
    @Reference
    private DLFileVersionLocalService _dlFileVersionLocalService;
    
    @Reference
	ComGaursCommonUtil comGaursCommonUtil;
    
    @Reference
    private UserLocalService _userLocalService;


}
