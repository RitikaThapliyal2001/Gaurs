package com.gaurs.project.creation.form.web.portlet;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.ObjectReader;
import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.project.creation.form.web.constants.ComGaursProjectCreationFormWebPortletKeys;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.model.User;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.service.UserLocalServiceUtil;
import com.liferay.portal.kernel.util.ParamUtil;

import java.util.List;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(
    immediate = true,
    property = {
        "javax.portlet.name=" + ComGaursProjectCreationFormWebPortletKeys.COMGAURSPROJECTCREATIONFORMWEB,
        "mvc.command.name=/save/the/data/of/add/user"
    },
    service = MVCResourceCommand.class
)
public class ProjectCreationAddUserResourceCommand implements MVCResourceCommand {

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        String userName = ParamUtil.getString(resourceRequest, "userName").trim();
        String userEmail = ParamUtil.getString(resourceRequest, "userEmail").trim();

        JSONObject apiRequestJSON = JSONFactoryUtil.createJSONObject();
        apiRequestJSON.put("name", userName);
        apiRequestJSON.put("email", userEmail);

        ObjectMapper objectMapper = new ObjectMapper();
        ObjectReader reader = objectMapper.reader();
        JsonNode project = null;

        JSONArray jsonResponse = commonUtilService.getApi(resourceRequest,
                commonUtilService.constantsUtil("projectCreationAddUser"));

        boolean isDuplicate = false;

        // ✅ Check for duplicate in projectCreationAddUser API response
        for (int i = 0; i < jsonResponse.length(); i++) {
            JSONObject projectJson = jsonResponse.getJSONObject(i);
            try {
                project = reader.readTree(projectJson.toString());
            } catch (Exception e) {
                e.printStackTrace();
            }
            String userName1 = project.path("name").asText().trim();
            String userEmail1 = project.path("email").asText().trim();
            if (userName.equalsIgnoreCase(userName1) && userEmail.equalsIgnoreCase(userEmail1)) {
                isDuplicate = true;
                break;
            }
        }

        // ✅ Check for duplicate in Liferay Users with User Type "Gaurs user"
        if (!isDuplicate) {
            try {
                List<User> users = UserLocalServiceUtil.getUsers(-1, -1);
                for (User user : users) {
                    String userTypeCF = "";
                    try {
                        userTypeCF = (String) user.getExpandoBridge().getAttribute("User Type");
                    } catch (Exception e) {
                        // Log if needed
                    }

                    if ("Gaurs user".equalsIgnoreCase(userTypeCF)) {
                        String fullName = (user.getFirstName() + user.getLastName()).trim();
                        String email = user.getEmailAddress().trim();

                        if (fullName.equalsIgnoreCase(userName) && email.equalsIgnoreCase(userEmail)) {
                            isDuplicate = true;
                            break;
                        }
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        // ✅ Final Decision: Post API or Reject
        if (isDuplicate) {
            apiRequestJSON.put("success", false);
            System.out.println("Duplicate user found. Skipping API post.");
        } else {
            commonUtilService.postApi(apiRequestJSON, resourceRequest,
                    commonUtilService.constantsUtil("projectCreationAddUser"));
        }
        return false;
    }

    @Reference
    private ComGaursCommonUtil commonUtilService;
}
