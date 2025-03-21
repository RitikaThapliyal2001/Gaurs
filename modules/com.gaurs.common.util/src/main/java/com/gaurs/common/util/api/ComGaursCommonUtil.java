package com.gaurs.common.util.api;

import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONObject;


/**
 * @author hp
 */
public interface ComGaursCommonUtil {
	public String captchaApi();
	public void postApi(JSONObject jsonObject );
	public JSONArray getApi();
	public JSONArray patchApi(JSONObject jsonObject, long id );
	public JSONArray deleteApi(JSONObject jsonObject, long id );
}