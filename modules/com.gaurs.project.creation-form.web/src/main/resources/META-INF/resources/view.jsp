<%@ include file="/init.jsp" %>
<%@ include file="/creation-wizard.jsp" %>
<%@ include file="/project-details.jsp"%>
<%
    String friendlyURL = themeDisplay.getLayout().getFriendlyURL();
%>
<div id="document-show"></div>
<script>
   var currentFriendlyURL = "<%=friendlyURL%>";
    if (currentFriendlyURL.indexOf("/projects") !== -1) {
        $("#project-list-table").DataTable({
            pageLength: 10,
            lengthMenu: [5, 10, 20, 50],
            order: [],
            autoWidth: false
        }); 
    	fetchProjectsDataInTable();
        $("#project-list-table").removeClass("hide");
    	$("#project-creation-additional-detail").addClass("hide");
    	$("#project-creation").addClass("hide");
    	$(".wizard-navigation-box").addClass("hide");
    	$(".form-wizard-header").addClass("hide");
    }
</script>

