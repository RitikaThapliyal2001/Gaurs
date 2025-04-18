<%@page import="javax.portlet.PortletSession"%>
<%@page import="com.liferay.portal.kernel.util.ParamUtil"%>
<%@page import="com.liferay.portal.kernel.util.PortalUtil"%>
<%@page import="com.liferay.portal.kernel.util.Validator"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%@ taglib uri="http://java.sun.com/portlet_2_0" prefix="portlet" %>

<%@ taglib uri="http://liferay.com/tld/aui" prefix="aui" %><%@
taglib uri="http://liferay.com/tld/portlet" prefix="liferay-portlet" %><%@
taglib uri="http://liferay.com/tld/theme" prefix="liferay-theme" %><%@
taglib uri="http://liferay.com/tld/ui" prefix="liferay-ui" %>

<liferay-theme:defineObjects />

<portlet:defineObjects />
<%
long folderId=0L;
String currentStage="";
String portletId="";
String data="";
String projectTitle="";
String projectDate ="";
String projectDesc="";
String projectCat ="";
String projectExpecDelDate="";

PortletSession portletSessions = renderRequest.getPortletSession();
 projectTitle = (String) portletSessions.getAttribute("projectTitle");
 projectDate = (String) portletSessions.getAttribute("projectDate");
 projectDesc = (String) portletSessions.getAttribute("description");
 projectCat = (String) portletSessions.getAttribute("projectCategory");
 projectExpecDelDate = (String) portletSessions.getAttribute("expectedDeliveryDate");
 String fullUrl = themeDisplay.getURLCurrent();
 System.out.println("Full URL: " + fullUrl);
 if(fullUrl.equals("/group/admin-portal/project-creation")){
      portletSessions.removeAttribute("projectTitle");
      portletSessions.removeAttribute("projectDate");
      portletSessions.removeAttribute("description");
      portletSessions.removeAttribute("projectCategory");
      portletSessions.removeAttribute("expectedDeliveryDate");

      System.out.println("Session attributes cleared.");
 }


HttpServletRequest httpServletRequest = PortalUtil.getOriginalServletRequest(request);
if (Validator.isNotNull(ParamUtil.getLong(request, "folderId"))) {
	folderId = ParamUtil.getLong(request, "folderId");
}else if (Validator.isNotNull(httpServletRequest.getParameter("folderId"))) {
	folderId = Long.valueOf(httpServletRequest.getParameter("folderId"));
} 
if (Validator.isNotNull(ParamUtil.getString(request, "_current_stage"))) {
	currentStage = ParamUtil.getString(request, "_current_stage");
}else if (Validator.isNotNull(httpServletRequest.getParameter("_current_stage"))) {
	currentStage = (httpServletRequest.getParameter("_current_stage"));
} System.out.println("current stages is -------------"+currentStage);
if(Validator.isNull(folderId)){
	if (Validator.isNotNull(ParamUtil.getLong(request, "_com_liferay_document_library_web_portlet_DLPortlet_folderId"))) {
		folderId = ParamUtil.getLong(request, "_com_liferay_document_library_web_portlet_DLPortlet_folderId");
	}else if (Validator.isNotNull(httpServletRequest.getParameter("_com_liferay_document_library_web_portlet_DLAdminPortlet_folderId"))) {
		folderId = Long.valueOf(httpServletRequest.getParameter("_com_liferay_document_library_web_portlet_DLAdminPortlet_folderId"));
	} 
}

if (Validator.isNotNull(ParamUtil.getLong(request, "p_p_id"))) {
	portletId = ParamUtil.getString(request, "p_p_id");
}else if ((Validator.isNotNull(httpServletRequest.getParameter("p_p_id")))) {
	portletId = String.valueOf(httpServletRequest.getParameter("p_p_id"));
} 
if(portletId.equals("com_liferay_document_library_web_portlet_DLAdminPortlet")){
	currentStage="Documents";
}

if (Validator.isNotNull(ParamUtil.getLong(request, "_com_gaurs_project_creation_form_web_ComGaursProjectCreationFormWebPortlet_data"))) {
	data = ParamUtil.getString(request, "_com_gaurs_project_creation_form_web_ComGaursProjectCreationFormWebPortlet_data");
	System.out.println("data is ------------"+data);
}
if (Validator.isNotNull(httpServletRequest.getParameter("_com_gaurs_project_creation_form_web_ComGaursProjectCreationFormWebPortlet_data"))) {
	data = httpServletRequest.getParameter("_com_gaurs_project_creation_form_web_ComGaursProjectCreationFormWebPortlet_data");
	String[] parts = data.split("\\*");
	if (parts.length >= 5) {
		projectTitle = parts[0];
		projectDate = parts[1];
		projectDesc = parts[2];
		projectCat = parts[3];
		projectExpecDelDate = parts[4];

		System.out.println("First Value: " + projectTitle);
		System.out.println("Second Value: " + projectDate);
		System.out.println("Third Value: " + projectDesc);
		System.out.println("Fourth Value: " + projectCat);
		System.out.println("Fifth Value: " + projectExpecDelDate);
	} else {
		System.out.println("Unexpected number of data fields.");
	}
}
System.out.println("folderId is-----------------"+folderId);
 %>
