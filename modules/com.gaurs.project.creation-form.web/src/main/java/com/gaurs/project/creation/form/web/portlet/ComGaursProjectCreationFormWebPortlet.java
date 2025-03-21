package com.gaurs.project.creation.form.web.portlet;

import com.gaurs.project.creation.form.web.constants.ComGaursProjectCreationFormWebPortletKeys;

import com.liferay.portal.kernel.portlet.bridges.mvc.MVCPortlet;

import javax.portlet.Portlet;

import org.osgi.service.component.annotations.Component;

/**
 * @author hp
 */
@Component(
	property = {
		"com.liferay.portlet.display-category=category.Gaurs",
		"com.liferay.portlet.header-portlet-css=/css/main.css",
		"com.liferay.portlet.instanceable=true",
		"javax.portlet.display-name=GaursProjectCreationFormWeb",
		"javax.portlet.init-param.template-path=/",
		"javax.portlet.init-param.view-template=/view.jsp",
		"javax.portlet.name=" + ComGaursProjectCreationFormWebPortletKeys.COMGAURSPROJECTCREATIONFORMWEB,
		"javax.portlet.resource-bundle=content.Language",
		"javax.portlet.security-role-ref=power-user,user"
	},
	service = Portlet.class
)
public class ComGaursProjectCreationFormWebPortlet extends MVCPortlet {
}