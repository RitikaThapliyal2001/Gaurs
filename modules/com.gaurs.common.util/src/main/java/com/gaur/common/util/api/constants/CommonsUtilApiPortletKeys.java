package com.gaur.common.util.api.constants;

import com.gaurs.common.util.api.ComGaursCommonUtil;

import org.osgi.service.component.annotations.Component;

/*@Component(service = ComGaursCommonUtil.class)*/

public class CommonsUtilApiPortletKeys {
	public static String CAPTCHA_URL="http://localhost:8080/o/captcha/v1.0/captcha/challenge";
	public static String CATEGORY_URL="http://localhost:8080/o/c/categories/";
	public String TICKET_URL="http://localhost:8080/o/c/ticketgenerations/";
	public  String PROJECT_CREATION_URL="http://localhost:8080/o/c/projectcreations/";
//	public static String API_CLIENT_ID="id-e7564785-6d3a-d81a-3d81-d6a4b33feb6f";
//	public static String API_CLIENT_SECRET="secret-c7739c8f-729e-8bee-383d-1e7c23ded3";
}
