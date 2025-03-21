package com.gaurs.common.util.api;

import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONObject;

import javax.portlet.ResourceRequest;


/**
 * @author hp
 */
public interface ComGaursCommonUtil {
	public String captchaApi();
	public String postApi(JSONObject jsonObject,ResourceRequest resourceRequest,String Url);
	public JSONArray getApi(ResourceRequest resourceRequest);
	public JSONArray patchApi(JSONObject jsonObject, long id,ResourceRequest resourceRequest);
	public JSONArray deleteApi(long id,ResourceRequest resourceRequest);
	public String constantsUtil(String tpye);
}