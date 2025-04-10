package com.gaurs.common.util.api;

import com.liferay.document.library.kernel.model.DLFolder;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONObject;

import javax.portlet.ResourceRequest;


/**
 * @author hp
 */
public interface ComGaursCommonUtil {
	public JSONObject captchaApi();
	public String postApi(JSONObject jsonObject,ResourceRequest resourceRequest,String Url);
	public JSONArray getApi(ResourceRequest resourceRequest,String Url);
	public JSONArray getFilterApi(ResourceRequest resourceRequest,String Url);
	public JSONArray patchApi(JSONObject jsonObject, long id,ResourceRequest resourceRequest,String Url);
	public JSONArray deleteApi(long id,ResourceRequest resourceRequest,String Url);
	public String constantsUtil(String tpye);
	public JSONArray defaultFolderJson();
    public int verifyCaptcha(JSONObject jsonObject );
	public void sendMailToUsers(String subject,String fromAddress, String addresslist,String body);
	public String getTemplateFromJournalArticle(long groupId, String urlTitle);
	public void updateFolderPermissionGuest(DLFolder dlFolder) throws Exception;
}