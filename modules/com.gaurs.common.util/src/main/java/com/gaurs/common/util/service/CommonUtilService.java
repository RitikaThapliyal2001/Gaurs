package com.gaurs.common.util.service;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.mashape.unirest.http.HttpResponse;
import com.mashape.unirest.http.Unirest;
import com.mashape.unirest.http.exceptions.UnirestException;

import org.json.JSONException;

public class CommonUtilService implements ComGaursCommonUtil {
private static Log _log=LogFactoryUtil.getLog(CommonUtilService.class.getName());
	@Override
	public String captchaApi() {
		try {
			HttpResponse<String> response;
			Unirest.setTimeouts(0, 0);
			 response = Unirest.get("http://localhost:8080/o/captcha/v1.0/captcha/challenge")
			  .header("Cookie", "GUEST_LANGUAGE_ID=en_US; JSESSIONID=C785FF0E66210C62997A87049980704F")
			  .asString();
			JSONObject jsonObj;
			System.out.println("token--"+response.getCode());
			try {
				jsonObj = JSONFactoryUtil.createJSONObject(response.getBody());
			} catch (JSONException e) {
			} catch (com.liferay.portal.kernel.json.JSONException e) {
			}
		} catch (UnirestException e) {
			
		}
		return null;
	}

	
}
