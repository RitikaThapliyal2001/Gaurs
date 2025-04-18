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
    // Initialize DataTable
    new DataTable('#project-list-table', {
        columnDefs: [
            {
                targets: [0],
                orderData: [0, 1]
            },
            {
                targets: [1],
                orderData: [1, 0]
            },
            {
                targets: [4],
                orderData: [4, 0]
            }
        ]
    });

    // Fetch and populate data
    fetchProjectsDataInTable();
    $(".data-table-box").find(".dt-layout-row").first().addClass("hide");

    // Show project list and hide project creation details
    $(".project-details").removeClass("hide");
    $("#project-list-table").removeClass("hide");
    $("#project-creation-additional-detail, .project-creation-section").addClass("hide");
    /* $("#project-creation").addClass("hide"); */
    $(".wizard-navigation-box").addClass("hide");
    $(".form-wizard-header").addClass("hide");
    $(".project-creation").addClass("hide");
} else {
   /*  $(".project-details").addClass("hide"); */
    $(".project-creation-section").removeClass("hide");
}


</script>

