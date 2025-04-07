<% if(friendlyURL.equals("ticket-generation")) { %>
<div class="gaurs-popup" id="successPopup">
    <div class="gaurs-popup-content">
        <div class="gaurs-popup-icon">
            <i class="fas fa-check-circle"></i>
        </div>
        <h3 class="gaurs-popup-title"><liferay-ui:message key="Ticket Submitted Successfully!" /></h3>
        <p class="gaurs-popup-message"><liferay-ui:message key="Your ticket has been submitted successfully. We'll get back to you soon." /></p>
        
        <div class="popup-details">
            <div class="popup-item">
                <span>Name of Applicant:</span> <span id="applicant_name"></span>
            </div>
            <div class="popup-item">
                <span>Name of Department:</span> <span id="department_name"></span>
            </div>
            <div class="popup-item">
                <span>Reference Number:</span> <span id="reference_number"></span>
            </div>
        </div>
        
        <button type="button" class="gaurs-popup-button" id="closePopup"><liferay-ui:message key="Close" /></button>
    </div>
</div>
<%}%>