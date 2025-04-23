package com.gaurs.common.util.service;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.liferay.counter.kernel.service.CounterLocalServiceUtil;
import com.liferay.document.library.kernel.model.DLFolder;
import com.liferay.journal.model.JournalArticle;
import com.liferay.journal.model.JournalArticleDisplay;
import com.liferay.journal.service.JournalArticleLocalServiceUtil;
import com.liferay.mail.kernel.model.MailMessage;
import com.liferay.mail.kernel.service.MailServiceUtil;
import com.liferay.petra.string.StringPool;
import com.liferay.portal.kernel.exception.NoSuchResourcePermissionException;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.model.ResourceAction;
import com.liferay.portal.kernel.model.ResourceConstants;
import com.liferay.portal.kernel.model.ResourcePermission;
import com.liferay.portal.kernel.model.Role;
import com.liferay.portal.kernel.model.role.RoleConstants;
import com.liferay.portal.kernel.security.permission.ActionKeys;
import com.liferay.portal.kernel.service.ResourceActionLocalServiceUtil;
import com.liferay.portal.kernel.service.ResourcePermissionLocalServiceUtil;
import com.liferay.portal.kernel.service.RoleLocalServiceUtil;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.Validator;
import com.liferay.portal.kernel.util.WebKeys;
import com.mashape.unirest.http.HttpResponse;
import com.mashape.unirest.http.Unirest;
import com.mashape.unirest.http.exceptions.UnirestException;

import javax.mail.internet.InternetAddress;
import javax.portlet.ResourceRequest;

import org.json.JSONException;
import org.osgi.service.component.annotations.Component;

@Component(service = ComGaursCommonUtil.class)
public class CommonUtilImpl implements ComGaursCommonUtil {
	public static final String PROJECT_CREATION_URL = "https://gaurs.giksindia.com/o/c/projectcreations/";
	public static final String TICKET_URL = "https://gaurs.giksindia.com/o/c/ticketgenerations/";
	public static final String CATEGORY_URL = "https://gaurs.giksindia.com/o/c/categories/";
	public static final String PROJECT_CREATION_ADDITIONAL_DETAIL_URL="https://gaurs.giksindia.com/o/c/projectcreationadditionaldetails/";
	public static final String PROJECT_CREATION_ADD_USER_URL="https://gaurs.giksindia.com/o/c/projectcreationaddusers/";
	public static final String PROJECT_TO_DO_URL="https://gaurs.giksindia.com/o/c/projecttodoses/";
	public static final String ROLE="https://gaurs.giksindia.com/o/c/roles/";
	public static final String DEPARTMENT="https://gaurs.giksindia.com/o/c/departments/"; 
	private static Log _log = LogFactoryUtil.getLog(CommonUtilImpl.class.getName());
	public static String tokenValue = "";

	public static void getAccessToken(ResourceRequest resourceRequest) {
		String url = "https://gaurs.giksindia.com/o/oauth2/token";
		Unirest.setTimeouts(0, 0);
		JSONObject jsonObj = null;
		ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
		String clientId = (String) themeDisplay.getScopeGroup().getExpandoBridge().getAttribute("Client Id");
		String clientSecret = (String) themeDisplay.getScopeGroup().getExpandoBridge().getAttribute("Client secret");
		HttpResponse<String> response = null;
		try {
			response = Unirest.post(url).header("Content-Type", "application/x-www-form-urlencoded")
					.field("client_id", clientId).field("client_secret", clientSecret)
					.field("grant_type", "client_credentials").asString();
			try {
				jsonObj = JSONFactoryUtil.createJSONObject(response.getBody());
			} catch (JSONException e) {
				e.printStackTrace();
			} catch (com.liferay.portal.kernel.json.JSONException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			_log.error("TOKEN RESPONSE----------------" + response.getCode());
			if (Validator.isNotNull(jsonObj)) {
				tokenValue = jsonObj.getString("access_token");
			}
		} catch (UnirestException e) {
			_log.error("Error----------------" + e.getStackTrace());
		}
	}

	@Override
	public JSONObject captchaApi() {
		HttpResponse<String> response = null;
		try {
			Unirest.setTimeouts(0, 0);
			response = Unirest.get("https://gaurs.giksindia.com/o/captcha/v1.0/captcha/challenge")
					.header("accept", "application/json").asString();
		} catch (UnirestException e) {
		}
		JSONObject jsonObj = null;
		try {
			jsonObj = JSONFactoryUtil.createJSONObject(response.getBody());
		} catch (JSONException e) {
		} catch (com.liferay.portal.kernel.json.JSONException e) {
		}
		_log.info("CAPTCHA API RESPONSE  :" + response.getCode());
		return jsonObj;
	}

	@Override
	public String postApi(JSONObject jsonObject, ResourceRequest resourceRequest, String Url) {
		getAccessToken(resourceRequest);
		HttpResponse<String> response = null;
		try {

			response = Unirest.post(Url).header("Accept", "application/json").header("Content-Type", "application/json")
					.header("Authorization", "Bearer " + tokenValue).body(jsonObject.toString()).asString();

		} catch (UnirestException e) {
		}
		_log.info("RESPONSE----------------" + response.getCode());
		if (response.getCode() == 200) {
			return "Success";
		} else {
			return "error";
		}
	}

	@Override
	public JSONArray getApi(ResourceRequest resourceRequest, String Url) {
		getAccessToken(resourceRequest);
		HttpResponse<String> response = null;
		try {

			response = Unirest.get(Url + "?pageSize=-1").header("Accept", "application/json")
					.header("Content-Type", "application/json").header("Authorization", "Bearer " + tokenValue)
					.asString();

		} catch (UnirestException e) {
		}
		_log.info("RESPONSE OF GET API----------------" + response.getCode());
		// Getting response Array in JSON OBJECT
		JSONObject responseObj = null;
		try {
			responseObj = new JSONFactoryUtil().createJSONObject(response.getBody());
		} catch (Exception e) {
		}
		if (response.getCode() == 200) {
			return responseObj.getJSONArray("items");
		} else {

		}
		return null;
	}

	@Override
	public JSONArray patchApi(JSONObject jsonObject, long id, ResourceRequest resourceRequest, String Url) {
		getAccessToken(resourceRequest);
		HttpResponse<String> response = null;
		try {
			response = Unirest.patch(Url + id).header("Accept", "application/json")
					.header("Content-Type", "application/json").header("Authorization", "Bearer " + tokenValue)
					.body(jsonObject.toString()).asString();
		} catch (UnirestException e) {
			_log.info("error---------" + e.getStackTrace());
		}
		_log.info("PATCH API RESPONSE---------" + response.getCode());
		return null;
	}

	@Override
	public JSONArray deleteApi(long id, ResourceRequest resourceRequest, String Url) {
		getAccessToken(resourceRequest);
		HttpResponse<String> response = null;
		try {
			response = Unirest.delete(Url + id).header("Accept", "application/json")
					.header("Content-Type", "application/json").header("Authorization", "Bearer " + tokenValue)
					.asString();
		} catch (UnirestException e) {
			_log.info("error---------" + e.getStackTrace());
		}
		_log.info("DELTE API RESPONSE-------------" + response.getCode());
		return null;
	}

	@Override
	public String constantsUtil(String Type) {
		if (Type != null && Type.equals("Project")) {
			return PROJECT_CREATION_URL;
		} else if (Type != null && Type.equals("Ticket")) {
			return TICKET_URL;
		} else if (Type != null && Type.equals("categories")) {
			return CATEGORY_URL;
		}else if (Type != null && Type.contains("projectAdditionalDetail")) {
            return PROJECT_CREATION_ADDITIONAL_DETAIL_URL;
        }else if (Type != null && Type.contains("projectCreationAddUser")) {
            return PROJECT_CREATION_ADD_USER_URL;
        }else if (Type != null && Type.contains("projectToDoUser")) {
            return PROJECT_TO_DO_URL;
        }else if (Type != null && Type.contains("role")) {
            return ROLE;
        }else if (Type != null && Type.contains("department")) {
            return DEPARTMENT;
        }else {
			return "Invalid URL type";
		}
	}

	@Override
	public JSONArray defaultFolderJson() {
		JSONArray arryRequestJSON = JSONFactoryUtil.createJSONArray();

		arryRequestJSON.put("MEP");
		arryRequestJSON.put("Interior");
		arryRequestJSON.put("Transportation");
		arryRequestJSON.put("Facade Consultation");
		arryRequestJSON.put("Lighting Design");
		arryRequestJSON.put("Swimming pool and Water");
		arryRequestJSON.put("Others");
		arryRequestJSON.put("Structure");
		arryRequestJSON.put("Architecture");

		return arryRequestJSON;
	}

	@Override
	public int verifyCaptcha(JSONObject verificationObj) {
		Unirest.setTimeouts(0, 0);
		HttpResponse<String> response = null;
		try {
			response = Unirest.post("https://gaurs.giksindia.com/o/captcha/v1.0/captcha/response")
					.header("Accept", "application/json").header("Content-Type", "application/json")
					.basicAuth("test@liferay.com", "test").body(verificationObj.toString()).asString();
		} catch (Exception e) {
			e.printStackTrace();
		}
		_log.info("Captcha Verification Challange--" + response.getCode());
		return response.getCode();
	}
	

	@Override
	public void sendMailToUsers(String subject, String fromAddress, String addresslist, String body) {
		try {
			InternetAddress from = new InternetAddress(fromAddress);
			InternetAddress[] to = InternetAddress.parse(addresslist);
			_log.debug("InternetAddress------" + to);
			MailMessage mailMessage = new MailMessage(from, subject, body, true);
			mailMessage.setTo(to);
			MailServiceUtil.sendEmail(mailMessage);
			_log.info("Mail sent");
		} catch (Exception e) {
			_log.error("Could not send mail ----- " + e);
		}
	}
	@Override
	public String getTemplateFromJournalArticle(long groupId, String urlTitle) {
		JournalArticle journalArticle = null;
		String contentBody = StringPool.BLANK;
		try {
			journalArticle = JournalArticleLocalServiceUtil.getArticleByUrlTitle(groupId, urlTitle);
			JournalArticleDisplay articleDisplay = JournalArticleLocalServiceUtil.getArticleDisplay(groupId,
					journalArticle.getArticleId(), null, "en_US", null);
			if (Validator.isNotNull(articleDisplay)) {
				contentBody = articleDisplay.getContent();
			}
		} catch (Exception e) {
			_log.info("WEB TEMPLATE ERROR----"+e.getCause());
		}

		return contentBody;
	}

	@Override
	public JSONArray getFilterApi(ResourceRequest resourceRequest, String Url) {
		getAccessToken(resourceRequest);
		HttpResponse<String> response = null;
		try {

			response = Unirest.get(Url).header("Accept", "application/json")
					.header("Content-Type", "application/json").header("Authorization", "Bearer " + tokenValue)
					.asString();

		} catch (UnirestException e) {
		}
		_log.info("RESPONSE OF GET API----------------" + response.getCode());
		// Getting response Array in JSON OBJECT
		JSONObject responseObj = null;
		try {
			responseObj = new JSONFactoryUtil().createJSONObject(response.getBody());
		} catch (Exception e) {
		}
		if (response.getCode() == 200) {
			return responseObj.getJSONArray("items");
		} else {

		}
		return null;
	}

	@Override
	public synchronized void updateFolderPermissionGuest(DLFolder dlFolder) throws Exception {
		// TODO Auto-generated method stub
		ResourcePermission resourcePermission = null;
		final Role siteMemberRole = RoleLocalServiceUtil.getRole(dlFolder.getCompanyId(), RoleConstants.GUEST);
		ResourceAction resourceAction = ResourceActionLocalServiceUtil.getResourceAction(DLFolder.class.getName(),ActionKeys.VIEW);
		try {
			resourcePermission = ResourcePermissionLocalServiceUtil.getResourcePermission(dlFolder.getCompanyId(),
					DLFolder.class.getName(), ResourceConstants.SCOPE_INDIVIDUAL,
					String.valueOf(dlFolder.getPrimaryKey()), siteMemberRole.getRoleId());
 
			if (Validator.isNotNull(resourcePermission)) {
 
				resourcePermission.setActionIds(resourceAction.getBitwiseValue());
				ResourcePermissionLocalServiceUtil.updateResourcePermission(resourcePermission);
			}
		} catch (NoSuchResourcePermissionException e) {
 
			resourcePermission = ResourcePermissionLocalServiceUtil
					.createResourcePermission(CounterLocalServiceUtil.increment());
			resourcePermission.setCompanyId(dlFolder.getCompanyId());
			resourcePermission.setName(DLFolder.class.getName());
			resourcePermission.setScope(ResourceConstants.SCOPE_INDIVIDUAL);
			resourcePermission.setPrimKey(String.valueOf(dlFolder.getPrimaryKey()));
			resourcePermission.setRoleId(siteMemberRole.getRoleId());
			resourcePermission.setActionIds(resourceAction.getBitwiseValue());// (ActionKeys.VIEW);
			ResourcePermissionLocalServiceUtil.addResourcePermission(resourcePermission);
		}
	}
}
