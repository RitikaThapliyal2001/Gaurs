<%@page import="com.liferay.portal.kernel.model.Role"%>
<%@page import="java.util.List"%>
<%@page import="com.liferay.portal.kernel.model.role.RoleConstants"%>
<%@page import="com.liferay.portal.kernel.service.RoleLocalServiceUtil"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%@ taglib uri="http://java.sun.com/portlet_2_0" prefix="portlet" %>

<%@ taglib uri="http://liferay.com/tld/aui" prefix="aui" %><%@
taglib uri="http://liferay.com/tld/portlet" prefix="liferay-portlet" %><%@
taglib uri="http://liferay.com/tld/theme" prefix="liferay-theme" %><%@
taglib uri="http://liferay.com/tld/ui" prefix="liferay-ui" %>

<liferay-theme:defineObjects />

<portlet:defineObjects />


<% boolean checkAdmin=false;
    long userId = themeDisplay.getUserId();
    boolean isAdmin = false;

   List<Role> roleOfUser= RoleLocalServiceUtil.getUserRoles(userId);
   for(Role roles:roleOfUser){
	   if(roles.getName().equals(RoleConstants.ADMINISTRATOR)||roles.equals(RoleConstants.POWER_USER)){
		   checkAdmin=true;
		   break;
	   }
   }
%>

