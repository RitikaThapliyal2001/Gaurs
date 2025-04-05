<fieldset class="wizard-fieldset" id="documentsFieldset">
<%  if(folderId>0) {%>
<div id="documents-box" class="hide">
<liferay-portlet:runtime 
    portletName="com_liferay_document_library_web_portlet_DLAdminPortlet"
    queryString='<%= "mvcRenderCommandName=/document_library/view&folderId=" + folderId + "&showActions=true" %>' 
/>
</div>
 <%}%>
 <%@ include file="/creation-wizard-button.jsp"%>
</fieldset>