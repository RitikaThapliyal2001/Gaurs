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
<%@ include file="/project-creation.jsp" %>
<%@ include file="/project-creation-additional-details.jsp" %>
<%
long folderId=0L;
HttpServletRequest httpServletRequest = PortalUtil.getOriginalServletRequest(request);
if (Validator.isNotNull(ParamUtil.getLong(request, "folderId"))) {
	folderId = ParamUtil.getLong(request, "folderId");
}else if (Validator.isNotNull(httpServletRequest.getParameter("folderId"))) {
	folderId = Long.valueOf(httpServletRequest.getParameter("folderId"));
} 
if(Validator.isNull(folderId)){
	if (Validator.isNotNull(ParamUtil.getLong(request, "_com_liferay_document_library_web_portlet_DLPortlet_folderId"))) {
		folderId = ParamUtil.getLong(request, "_com_liferay_document_library_web_portlet_DLPortlet_folderId");
	}else if (Validator.isNotNull(httpServletRequest.getParameter("_com_liferay_document_library_web_portlet_DLAdminPortlet_folderId"))) {
		folderId = Long.valueOf(httpServletRequest.getParameter("_com_liferay_document_library_web_portlet_DLAdminPortlet_folderId"));
	} 
}
 %>
 <%
 System.out.println("folderId is-----------------"+folderId);
 if(folderId>0) {%>
<liferay-portlet:runtime 
    portletName="com_liferay_document_library_web_portlet_DLAdminPortlet"
    queryString='<%= "mvcRenderCommandName=/document_library/view&folderId=" + folderId + "&showActions=true" %>' 
/>

 <%}%>