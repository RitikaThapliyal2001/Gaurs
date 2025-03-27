<%@ include file="/init.jsp" %>
<p>
<b><liferay-ui:message key="comgaursprojectcreationformweb.caption"/></b>
</p>
<%
    String friendlyURL = themeDisplay.getLayout().getFriendlyURL();
%>
<script>
    var currentFriendlyURL = "<%=friendlyURL%>";
    if (currentFriendlyURL.indexOf("/projects") !== -1) {
        $("#project-list-table").removeClass("hide");
    }
    else if(currentFriendlyURL.indexOf("/project-creation") !== -1){
    	$("#project-creation-additional-detail").removeClass("hide");
    	$("#project-creation").removeClass("hide");
    }
</script>
