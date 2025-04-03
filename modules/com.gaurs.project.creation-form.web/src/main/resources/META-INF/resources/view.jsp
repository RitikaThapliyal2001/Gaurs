<%@ include file="/init.jsp" %>
<%@ include file="/creation-wizard.jsp" %>
<%
    String friendlyURL = themeDisplay.getLayout().getFriendlyURL();
%>
<div id="document-show"></div>
<script>
  <%--   var currentFriendlyURL = "<%=friendlyURL%>";
    if (currentFriendlyURL.indexOf("/projects") !== -1) {
        $("#project-list-table").removeClass("hide");
    	$("#project-creation-additional-detail").addClass("hide");
    	$("#project-creation").addClass("hide");
    }
    else if(currentFriendlyURL.indexOf("/project-creation") !== -1){
    	$("#project-creation-additional-detail").removeClass("hide");
    	$("#project-creation").removeClass("hide");
        $("#project-list-table").addClass("hide");

    } --%>
</script>

