package com.gaurs.project.creation.form.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.project.creation.form.web.constants.ComGaursProjectCreationFormWebPortletKeys;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.model.Role;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.RoleLocalServiceUtil;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.util.ParamUtil;

import java.io.IOException;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
    "javax.portlet.name=" + ComGaursProjectCreationFormWebPortletKeys.COMGAURSPROJECTCREATIONFORMWEB,
    "mvc.command.name=/user/data/getting"
}, service = MVCResourceCommand.class)
public class ProjectUserDataGetResourceCommand implements MVCResourceCommand {

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {
    	String projectTitle=ParamUtil.getString(resourceRequest, "projectTitle");
    	String projectCategory=ParamUtil.getString(resourceRequest, "projectCategory");
    	System.out.println("projectTitle is----------"+projectTitle);
    	System.out.println("projectCategory is----------"+projectCategory);
        JSONObject responseJSON = JSONFactoryUtil.createJSONObject();
        JSONArray matchedUsersArray = JSONFactoryUtil.createJSONArray();

        System.out.println("------------ Inside the user data getting resource command -----------");

        try {
            JSONArray apiUsersArray = commonUtilService.getApi(resourceRequest,
                    commonUtilService.constantsUtil("projectCreationAddUser"));

            // Prepare a Set for quick lookup
            Set<String> apiNameEmailSet = new HashSet<>();
            for (int i = 0; i < apiUsersArray.length(); i++) {
                JSONObject apiUser = apiUsersArray.getJSONObject(i);
                String apiName = apiUser.getString("name", "").trim();
                String apiEmail = apiUser.getString("email", "").trim();
                String apiProjectTitle = apiUser.getString("projectTitle", "").trim();
                String apiProjectCategory = apiUser.getString("projectCategory", "").trim();
              	System.out.println("apiName is----------"+apiName);
            	System.out.println("apiEmail is----------"+apiEmail);
              	System.out.println("apiProjectTitle is----------"+apiProjectTitle);
            	System.out.println("apiProjectCategory is----------"+apiProjectCategory);
                if (!apiName.isEmpty() && !apiEmail.isEmpty() &&
                        apiProjectTitle.equals(projectTitle) &&
                        apiProjectCategory.equals(projectCategory)) {
                	System.out.println("inside if---------");
                        apiNameEmailSet.add(apiName + "|" + apiEmail);
                    }
            }

            List<User> allUsers = UserLocalServiceUtil.getUsers(-1, -1);
            for (User user : allUsers) {
                String fullName = (user.getFirstName() + " " + user.getLastName()).trim();
                String email = user.getEmailAddress().trim();
                String key = fullName + "|" + email;

                if (apiNameEmailSet.contains(key)) {
                    JSONObject userJSON = JSONFactoryUtil.createJSONObject();
                    userJSON.put("fullName", fullName);
                    userJSON.put("email", email);

                    // Add roles
                    List<Role> userRoles = RoleLocalServiceUtil.getUserRoles(user.getUserId());
                    JSONArray rolesArray = JSONFactoryUtil.createJSONArray();
                    for (Role role : userRoles) {
                        rolesArray.put(role.getName());
                    }
                    userJSON.put("roles", rolesArray);

                    matchedUsersArray.put(userJSON);
                }
            }

            responseJSON.put("users", matchedUsersArray);
			 responseJSON.put("allUserData", apiUsersArray);
            System.out.println("apiUsersArray is -----------"+matchedUsersArray);
            resourceResponse.setContentType("application/json");
            resourceResponse.getWriter().write(responseJSON.toString());

        } catch (Exception e) {
            e.printStackTrace();
            try {
                responseJSON.put("error", "Failed to fetch user data.");
                resourceResponse.getWriter().write(responseJSON.toString());
            } catch (IOException ioException) {
                ioException.printStackTrace();
            }
        }

        return false; // returning false so other resources can also be processed if needed
    }

    @Reference
    private ComGaursCommonUtil commonUtilService;
}
