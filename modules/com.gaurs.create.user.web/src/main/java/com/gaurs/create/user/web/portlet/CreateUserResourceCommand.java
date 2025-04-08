package com.gaurs.create.user.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.create.user.web.constants.ComGaursCreateUserWebPortletKeys;
import com.liferay.expando.kernel.model.ExpandoBridge;
import com.liferay.portal.kernel.exception.PortalException;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.model.Role;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.model.UserConstants;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.GroupLocalServiceUtil;
import com.liferay.portal.kernel.service.RoleLocalServiceUtil;
import com.liferay.portal.kernel.service.ServiceContext;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.StringUtil;
import com.liferay.portal.kernel.util.Validator;
import com.liferay.portal.kernel.util.WebKeys;

import java.io.IOException;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComGaursCreateUserWebPortletKeys.COMGAURSCREATEUSERWEB,
		"mvc.command.name=/user/Data/Info", }, service = MVCResourceCommand.class)
public class CreateUserResourceCommand implements MVCResourceCommand {
	private static Log _log = LogFactoryUtil.getLog(CreateUserResourceCommand.class.getName());
	/**
	 * Adding User For Gaurs Using Custom Roles Getting Roles From FrontEnd And
	 * Creating in LR
	 */
	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		JSONObject responseObject = JSONFactoryUtil.createJSONObject();
		ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
		String firstName = ParamUtil.getString(resourceRequest, "firstName");
		String lastName = ParamUtil.getString(resourceRequest, "lastName");
		String email = ParamUtil.getString(resourceRequest, "email");
		String role = ParamUtil.getString(resourceRequest, "role");
		String password = ParamUtil.getString(resourceRequest, "password");
		String confirmPassword = ParamUtil.getString(resourceRequest, "confirmPassword");
		String department = ParamUtil.getString(resourceRequest, "department");
		String consultant = ParamUtil.getString(resourceRequest, "consultant");
		long roleId = 0;
		Role customRole = null;
		/*
		 * These Roles Created Manually in LR And Set in FrontEnd Getting The roles From
		 * Front End Choosed By Admin
		 */
		try {
			customRole = RoleLocalServiceUtil.getRole(themeDisplay.getCompanyId(), role);
			roleId = customRole.getRoleId();
		} catch (PortalException e) {
		}
		boolean autoScreenName = true;
		ServiceContext serviceContext = new ServiceContext();
		String password1 = password;
		String password2 = confirmPassword;
		long creatorUserId = themeDisplay.getUserId();
		long companyId = themeDisplay.getCompanyId();
		boolean autoPassword = false;
		long groupId = themeDisplay.getSiteGroupId();
		long[] k = new long[0];
		long[] groupIds = new long[1];
		groupIds[0] = groupId;
		long[] roleIds = { roleId };
		String jobTitle = "";
		int prefixId = 0;
		int suffixId = 0;
		boolean male = true;
		Calendar cal = Calendar.getInstance();
		cal.setTime(new Date());
		int month = cal.get(Calendar.MONTH);
		int day = cal.get(Calendar.DAY_OF_MONTH);
		int year = cal.get(Calendar.YEAR);
		int birthdayMonth = month;
		int birthdayDay = day;
		int birthdayYear = year;
		long[] organizationIds = null;
		long[] userGroupIds = null;
		Locale locale = themeDisplay.getLocale();
		String screenName = firstName;
		boolean sendEmail = false;
		if (Validator.isNotNull(roleId)) {
			try {
				User user = UserLocalServiceUtil.addUser(creatorUserId, companyId, autoPassword, password1, password2,
						autoScreenName, screenName, email, locale, firstName, "", lastName, prefixId, suffixId, male,
						birthdayMonth, birthdayDay, birthdayYear, jobTitle, UserConstants.TYPE_REGULAR, groupIds,
						organizationIds, roleIds, userGroupIds, sendEmail, serviceContext);
				if (user != null) {
					String departmentCF = "Department";
					String departmentCFValue = department;

					ExpandoBridge expandoBridge = user.getExpandoBridge();
					expandoBridge.setAttribute(departmentCF, departmentCFValue);
					
					
					String userTypeCF = "User Type";
					String userTypeCFValue = "Gaurs User";

					ExpandoBridge userType = user.getExpandoBridge();
					userType.setAttribute(userTypeCF, userTypeCFValue);
					
					String consultantType = "Consultant Type";
					String consultantValue = consultant;

					ExpandoBridge expandoConsultant = user.getExpandoBridge();
					expandoConsultant.setAttribute(consultantType, consultantValue);

					UserLocalServiceUtil.updateUser(user);
					long userSiteGroupId = 41193L;
					assignSiteMembership(user, themeDisplay, roleId, userSiteGroupId);

				}
				responseObject.put("response", "0");
			} catch (PortalException e) {
				responseObject.put("response", "1");
			}
		} else {
			responseObject.put("response", "Provide a Role");
		}
		String templateFromJournalArticle = comGaursCommonUtil
				.getTemplateFromJournalArticle(themeDisplay.getScopeGroupId(), "");
		if (Validator.isNotNull(templateFromJournalArticle)) {
			templateFromJournalArticle = StringUtil.replace(templateFromJournalArticle,
					new String[] { "[$password$]"},
					new String[] { confirmPassword});
			comGaursCommonUtil.sendMailToUsers("Gaurs Admin",
					"gaurs@admin.com",themeDisplay.getUser().getEmailAddress(), templateFromJournalArticle);
			 _log.info("Mail Sent To Address ----------------" + themeDisplay.getUser().getEmailAddress());
		}


		/* Sending Response To ForntEnd For Confirmation */
		resourceResponse.setContentType("application/json");
		try {
			resourceResponse.getWriter().write(responseObject.toString());
		} catch (IOException e) {
		}

		return false;
	}

	
	private void assignSiteMembership(User user, ThemeDisplay themeDisplay, long roleId, long userSiteGroupId) {
	    try {
	        Role gaurAdminRole = RoleLocalServiceUtil.getRole(themeDisplay.getCompanyId(), "Gaur Admin");
	        long gaurAdminRoleId = gaurAdminRole.getRoleId();

	        // Remove all existing site memberships
	        long[] userGroups = user.getGroupIds();
	        for (long groupId : userGroups) {
	            UserLocalServiceUtil.deleteGroupUser(groupId, user.getUserId());
	        }

	        // Assign correct site membership
	        if (roleId == gaurAdminRoleId) {
	            long adminSiteGroupId = getSiteGroupIdByName(themeDisplay, "Admin Portal");
	            if (adminSiteGroupId > 0) {
	                UserLocalServiceUtil.addGroupUser(adminSiteGroupId, user.getUserId());
	            }
	        } else {
	            if (userSiteGroupId > 0) {
	                UserLocalServiceUtil.addGroupUser(userSiteGroupId, user.getUserId());
	            }
	        }
	    } catch (Exception e) {
	        _log.error("Error assigning site membership", e);
	    }
	}




	private long getSiteGroupIdByName(ThemeDisplay themeDisplay, String siteName) {
	    try {
	    	System.out.println("---------siteName---------"+siteName);
	        return GroupLocalServiceUtil.getGroup(themeDisplay.getCompanyId(), siteName).getGroupId();
	    } catch (PortalException e) {
	        _log.error("Site not found: " + siteName, e);
	        return 0;
	    }
	}


	@Reference
	ComGaursCommonUtil comGaursCommonUtil;
}
