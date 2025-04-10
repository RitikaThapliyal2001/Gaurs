package com.gaurs.project.creation.form.web.portlet;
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
        String projectTitle = ParamUtil.getString(resourceRequest, "projectTitle").trim();
        String projectCategory = ParamUtil.getString(resourceRequest, "projectCategory").trim();

        JSONObject apiRequestJSON = JSONFactoryUtil.createJSONObject();
        apiRequestJSON.put("name", userName);
        apiRequestJSON.put("email", userEmail);
        apiRequestJSON.put("projectCategory", projectCategory);
        apiRequestJSON.put("projectTitle", projectTitle);
         System.out.println();
       
        JSONArray jsonResponse = commonUtilService.getApi(resourceRequest,
                commonUtilService.constantsUtil("projectCreationAddUser"));

        String isDuplicate = "false";
        
        for (int i = 0; i < jsonResponse.length(); i++) {
	        JSONObject ticket = jsonResponse.getJSONObject(i);
	        String userName1 = ticket.getString("name", ""); 
	        String userEmail1 = ticket.getString("email", ""); 

	        // Condition: Match userName1 & userEmail1
	        if (userName.equalsIgnoreCase(userName1) && userEmail.equalsIgnoreCase(userEmail1)) {
            isDuplicate = "true";
              break;
          }
	    }
        
        System.out.println("------------isDuplicate"+isDuplicate);
        

        // Check for duplicate in Liferay Users with User Type "Gaurs user"
        if (isDuplicate.equals("false")) {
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
                    	System.out.println("inside the Gaurs User------"+userTypeCF);
                        String fullName =(user.getFirstName().trim() +" "+ user.getLastName()).trim();
                        String email = user.getEmailAddress().trim();
                        System.out.println("fullName------"+fullName);
                        System.out.println("email------"+email);
                        if (fullName.equals(userName) && email.equals(userEmail)) {
                            isDuplicate = "true";
                            break;
                        }
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        //Final Decision: Post API or Reject
        if (isDuplicate.equals("false")) {
            apiRequestJSON.put("success", false);
            System.out.println("Duplicate user found. Skipping API post.");
        } else {
            commonUtilService.postApi(apiRequestJSON, resourceRequest,
                    commonUtilService.constantsUtil("projectCreationAddUser"));
            System.out.println("data is created sucessfully----------");
        }
        return false;
    }


    @Reference
    private ComGaursCommonUtil commonUtilService;
}
