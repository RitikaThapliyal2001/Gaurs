package com.gaurs.create.user.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.create.user.web.constants.ComGaursCreateUserWebPortletKeys;
import com.liferay.adaptive.media.exception.AMRuntimeException.IOException;
import com.liferay.captcha.rest.dto.v1_0.Captcha;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.util.ParamUtil;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = { "javax.portlet.name=" + ComGaursCreateUserWebPortletKeys.COMGAURSCREATEUSERWEB,
		"mvc.command.name=/challenge/verification/url", }, service = MVCResourceCommand.class)
public class ResolvingCaptchaChallangeResourceCommand implements MVCResourceCommand {

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		String verificationText=ParamUtil.getString(resourceRequest, "solvedText");
		String captchaToken=ParamUtil.getString(resourceRequest, "captchaToken");
		 JSONObject jsonFeed = JSONFactoryUtil.createJSONObject(); 
		 JSONObject capVer = JSONFactoryUtil.createJSONObject(); 
		 capVer.put("token", captchaToken);
		 capVer.put("answer", verificationText);
		 int verifyCaptcha = _commonUtilImpl.verifyCaptcha(capVer);
		 try {
				jsonFeed.put("APP_DATA", verifyCaptcha);
				  resourceResponse.setContentType("application/json");
				  resourceResponse.getWriter().write(jsonFeed.toString()); 
				  } catch (IOException e){
					  e.printStackTrace(); } catch (java.io.IOException e) {
				}
				return false;
	}
	@Reference
	ComGaursCommonUtil _commonUtilImpl;
	}
