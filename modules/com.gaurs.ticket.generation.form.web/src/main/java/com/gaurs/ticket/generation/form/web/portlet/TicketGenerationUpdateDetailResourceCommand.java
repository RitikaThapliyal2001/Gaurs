package com.gaurs.ticket.generation.form.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.ticket.generation.form.web.constants.ComGaursTicketGenerationFormWebPortletKeys;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.StringUtil;
import com.liferay.portal.kernel.util.Validator;
import com.liferay.portal.kernel.util.WebKeys;

import java.util.List;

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
	private static Log _log = LogFactoryUtil.getLog(TicketGenerationUpdateDetailResourceCommand.class.getName());

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
		String data = ParamUtil.getString(resourceRequest, "data");
		String fieldName = ParamUtil.getString(resourceRequest, "fieldName");
		long id =ParamUtil.getLong(resourceRequest, "id");
		
		JSONObject apiRequestJSON = JSONFactoryUtil.createJSONObject();
		apiRequestJSON.put(fieldName, data);
		commonUtilService.patchApi(apiRequestJSON, id,resourceRequest,commonUtilService.constantsUtil("Ticket"));
		
		
		if(fieldName.equalsIgnoreCase("assignedTo")) {
			
			JSONArray allTickets = commonUtilService.getApi(resourceRequest, commonUtilService.constantsUtil("Ticket"));
			String ticketStatus= getTicketStatus(allTickets, id);
			
			String assignedUserMail=getUserEmailByFullName(data);
			
			  String templateFromJournalArticle = commonUtilService
						.getTemplateFromJournalArticle(themeDisplay.getScopeGroupId(), "Notification About Task Assigned");
				if (Validator.isNotNull(templateFromJournalArticle)) {
					templateFromJournalArticle = StringUtil.replace(templateFromJournalArticle,
							new String[] {"[$Username$]","[$status$]"},
							new String[] {data,ticketStatus});
					commonUtilService.sendMailToUsers("Gaurs Admin",
							"atulk7670@gmail.com",assignedUserMail, templateFromJournalArticle);
					 _log.info("Mail Sent To Address ----------------" + assignedUserMail);
				}
		}
		return false;
	}
	
	private String getUserEmailByFullName(String fullName) {
	    List<User> users = UserLocalServiceUtil.getUsers(-1, -1);
	    
	    for (User user : users) {
	        if (user.getFullName().equalsIgnoreCase(fullName)) {
	            return user.getEmailAddress();
	        }
	    }
	    return null;
	}
	
	private String getTicketStatus(JSONArray allTickets, Long cardId) {
	    for (int i = 0; i < allTickets.length(); i++) {
	        JSONObject ticket = allTickets.getJSONObject(i);
	        Long ticketId = ticket.getLong("id"); 
	        if (ticketId.equals(cardId)) {  
	            return ticket.getString("ticketStatus"); 
	        }
	    }
	    return "Not Found"; 
	}

	@Reference
	private ComGaursCommonUtil commonUtilService;
}
