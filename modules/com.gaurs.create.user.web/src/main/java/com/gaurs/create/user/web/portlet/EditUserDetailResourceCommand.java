package com.gaurs.create.user.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.create.user.web.constants.ComGaursCreateUserWebPortletKeys;
import com.liferay.expando.kernel.model.ExpandoBridge;
import com.liferay.portal.kernel.exception.PortalException;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.model.Role;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.repository.event.RepositoryEventType.Update;
import com.liferay.portal.kernel.service.RoleLocalServiceUtil;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.Validator;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.BatchUpdateException;
import java.sql.SQLException;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComGaursCreateUserWebPortletKeys.COMGAURSCREATEUSERWEB,
		"mvc.command.name=/edit/user/details", }, service = MVCResourceCommand.class)
public class EditUserDetailResourceCommand implements MVCResourceCommand {
	private static Log _log = LogFactoryUtil.getLog(EditUserDetailResourceCommand.class.getName());

	@Override
	public synchronized boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		String userId = ParamUtil.getString(resourceRequest, "userId");
		String newFirstName = ParamUtil.getString(resourceRequest, "editFirstName");
		String newLastName = ParamUtil.getString(resourceRequest, "editLastName");
		String newEmail = ParamUtil.getString(resourceRequest, "editEmail");
		String newConfirmPassword = ParamUtil.getString(resourceRequest, "editConfirmPass");
		String newDepartment = ParamUtil.getString(resourceRequest, "editDepartment");
		String newRole = ParamUtil.getString(resourceRequest, "editRole");
		User user = null;
	
		User updatePassword =null;
		if (Validator.isNotNull(newConfirmPassword)) {
			try {
				 updatePassword = UserLocalServiceUtil.updatePassword(
					    Long.valueOf(userId), newConfirmPassword, newConfirmPassword, false);
			} catch (NumberFormatException | PortalException e) {
			}
		}else {
			try {
				updatePassword = UserLocalServiceUtil.getUser(Long.valueOf(userId));
			} catch (NumberFormatException | PortalException e) {
				_log.info("[User Not Exist]");
			}
		}
		if (Validator.isNotNull(newFirstName)) {
			updatePassword.setFirstName(newFirstName);
		}

		if (Validator.isNotNull(newLastName)) {
			updatePassword.setLastName(newLastName);
		}

		if (Validator.isNotNull(newEmail)) {
			updatePassword.setEmailAddress(newEmail);
		}

		Role role = null;
		try {
			role = RoleLocalServiceUtil.getRole(updatePassword.getCompanyId(), newRole);
		} catch (PortalException e) {
		}
		long[] roleId = { role.getRoleId() };
		if (Validator.isNotNull(role)) {
			updatePassword.setRoleIds(roleId);
		}

		String departmentCF = "Department";
		String departmentCFValue = newDepartment;
		if (Validator.isNotNull(newDepartment)) {
			try {
				ExpandoBridge expandoBridge = user.getExpandoBridge();
				expandoBridge.setAttribute(departmentCF, departmentCFValue);
			} catch (Exception e) {
				_log.info("Custom Field Error");
			}

		}
	
		JSONObject jsonObject = JSONFactoryUtil.createJSONObject();
		//For Success
		jsonObject.put("status", "1");
		try {
			UserLocalServiceUtil.updateUser(updatePassword);
		} catch (Exception e) {
			e.printStackTrace();
			/* 
			 * throwing exception if email is duplicate
			 * 
			 *  */
			//For Error
			jsonObject.put("status", "0");
		}
		
		ResourceResponse resourceResponse1 = (ResourceResponse) resourceResponse;
		resourceResponse1.setContentType("application/json");
		PrintWriter writer = null;
		try {
			writer = resourceResponse1.getWriter();
		} catch (IOException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		writer.write(jsonObject.toString());
		writer.close();
		return false;
	}

	@Reference
	ComGaursCommonUtil _commonUtilImpl;

}
