<%--
/**
 * SPDX-FileCopyrightText: (c) 2000 Liferay, Inc. https://liferay.com
 * SPDX-License-Identifier: LGPL-2.1-or-later OR LicenseRef-Liferay-DXP-EULA-2.0.0-2023-06
 */
--%>

<%@ include file="/init.jsp" %>
<%
User user2 = (User)request.getAttribute(WebKeys.FORGOT_PASSWORD_REMINDER_USER);
if (Validator.isNull(authType)) {
    authType = company.getAuthType();
}
String login = (String)portletSession.getAttribute(WebKeys.FORGOT_PASSWORD_REMINDER_USER_EMAIL_ADDRESS);
Integer reminderAttempts = (Integer)portletSession.getAttribute(WebKeys.FORGOT_PASSWORD_REMINDER_ATTEMPTS);
if (reminderAttempts == null) {
    reminderAttempts = 0;
}
renderResponse.setTitle(LanguageUtil.get(request, "forgot-password"));
%>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<style>
/* Include the same CSS as login.jsp */
:root {
    --primary-color: #2E7D32;
    --secondary-color: #4CAF50;
    --accent-color: #8BC34A;
    --dark-color: #1B5E20;
    --light-color: #F1F8E9;
    --text-color: #333;
    --text-light: #666;
    --border-color: #E0E0E0;
    --shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
    --transition: all 0.5s cubic-bezier(0.25, 0.8, 0.25, 1);
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Poppins', sans-serif;
}
   .portlet{
         margin-bottom:0px;
        }

.outer-main {
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 20px;
}

.gaurs-wrapper {
    display: flex;
     color: var(--text-color);
     max-width: 1366px;
     margin:auto;
     width: 100%;
     border-radius: 16px;
     box-shadow: var(--shadow);
     height: 760px;
}

.gaurs-image-container {
    flex: 1;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 20px;
    position: relative;
    overflow: hidden;
}

.gaurs-image {
    width: 100%;
    height: 100%;
    object-fit: cover;
    border-radius: 12px;
}

.gaurs-content {
    flex: 1;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 40px;
}

.gaurs-form-container {
    width: 100%;
    max-width: 450px;
    position: relative;
}

.gaurs-form {
    width: 100%;
}

.gaurs-header {
    margin-bottom: 40px;
    text-align: center;
}

.gaurs-header img {
    width: 140px;
    height: auto;
    margin-bottom: 25px;
}

.gaurs-header h4 {
    font-size: 26px;
    font-weight: 600;
    color: var(--dark-color);
    margin-bottom: 8px;
}

.gaurs-header p {
    font-size: 15px;
    color: var(--text-light);
    font-weight: 400;
}

.gaurs-form-group {
    margin-bottom: 25px;
}

.gaurs-form-group label {
    display: block;
    font-size: 14px;
    font-weight: 500;
    margin-bottom: 8px;
    color: var(--text-color);
}

.gaurs-input {
    height: 50px;
    border: 1px solid var(--border-color);
    border-radius: 8px;
    padding: 12px 16px;
    font-size: 15px;
    transition: var(--transition);
    width: 100%;
}

.gaurs-input:focus {
    border-color: var(--accent-color);
    box-shadow: 0 0 0 3px rgba(139, 195, 74, 0.2);
    outline: none;
}

.gaurs-button {
    background-color: var(--primary-color);
    color: white;
    border: none;
    border-radius: 8px;
    padding: 14px;
    font-size: 16px;
    font-weight: 600;
    width: 100%;
    cursor: pointer;
    transition: var(--transition);
    margin-bottom: 20px;
}

.gaurs-button:hover {
    background-color: var(--dark-color);
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(46, 125, 50, 0.2);
}

.gaurs-link {
    text-align: center;
    margin-top: 8px;
}

.gaurs-link a {
    color: var(--primary-color);
    text-decoration: none;
    font-weight: 500;
    font-size: 15px;
    transition: var(--transition);
}

.gaurs-link a:hover {
    text-decoration: underline;
    color: var(--dark-color);
}

.gaurs-popup {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background-color: rgba(0, 0, 0, 0.6);
    display: none;
    align-items: center;
    justify-content: center;
    z-index: 1000;
}

.gaurs-popup.show {
    display: flex;
}

.gaurs-popup-content {
    background-color: white;
    padding: 40px;
    border-radius: 16px;
    text-align: center;
    max-width: 450px;
    width: 90%;
    box-shadow: var(--shadow);
}

.gaurs-popup-icon {
    font-size: 60px;
    color: var(--primary-color);
    margin-bottom: 25px;
}

.gaurs-popup-title {
    font-size: 24px;
    font-weight: 600;
    margin-bottom: 15px;
    color: var(--dark-color);
}

.gaurs-popup-message {
    font-size: 16px;
    color: var(--text-light);
    margin-bottom: 30px;
    line-height: 1.6;
}

.gaurs-popup-button {
    background-color: var(--primary-color);
    color: white;
    border: none;
    border-radius: 8px;
    padding: 12px 30px;
    font-size: 15px;
    font-weight: 500;
    cursor: pointer;
    transition: var(--transition);
    min-width: 120px;
}

.gaurs-popup-button:hover {
    background-color: var(--dark-color);
    transform: translateY(-2px);
}

.alert {
    padding: 15px;
    margin-bottom: 20px;
    border-radius: 8px;
    font-size: 14px;
}

.alert-success {
    background-color: #dff0d8;
    color: #3c763d;
}

.alert-danger {
    background-color: #f2dede;
    color: #a94442;
}
/* Captcha Styling - Only visual changes, no functional changes */
.gaurs-captcha-container {
    margin-bottom: 25px;
}

/* Style the captcha image */
.gaurs-captcha-container img {
    border: 1px solid var(--border-color);
    border-radius: 8px;
    padding: 10px;
    background-color: #f9f9f9;
    margin-bottom: 10px;
}

/* Style the captcha input field */
.gaurs-captcha-container input[type="text"] {
    height: 50px;
    border: 1px solid var(--border-color);
    border-radius: 8px;
    padding: 12px 16px;
    font-size: 15px;
    transition: var(--transition);
    width: 100%;
}

.gaurs-captcha-container input[type="text"]:focus {
    border-color: var(--accent-color);
    box-shadow: 0 0 0 3px rgba(139, 195, 74, 0.2);
    outline: none;
}

/* Style the refresh link */
.gaurs-captcha-container a {
    display: inline-flex;
    align-items: center;
    color: var(--primary-color);
    text-decoration: none;
    font-size: 14px;
    margin-top: 8px;
}

.gaurs-captcha-container a:hover {
    text-decoration: underline;
}

.gaurs-captcha-container a i {
    margin-right: 5px;
}
.taglib-captcha .refresh .lexicon-icon-reload {
    height: 26px;
    width: 35px;
    margin-bottom: 30px;
}


@media (max-width: 1024px) {
    .gaurs-wrapper {
        flex-direction: column;
        height: auto;
    }

    .gaurs-image-container {
        height: 300px;
        padding: 0;
    }

    .gaurs-content {
        padding: 40px 30px;
    }
}

@media (max-width: 576px) {
    .gaurs-header img {
        width: 100px;
    }

    .gaurs-header h4 {
        font-size: 22px;
    }

    .gaurs-image-container {
        height: 250px;
    }
}
</style>

<div class="outer-main">
    <div class="gaurs-wrapper">
        <div class="gaurs-image-container">
           <img src="/documents/d/asset-library-42997/admin-log-in" alt="GAURS Admin Login" class="gaurs-image">
        </div>
        <div class="gaurs-content">
            <div class="gaurs-form-container">
                <!-- Forgot Password Form -->
                <portlet:actionURL name="/login/forgot_password" var="forgotPasswordURL">
                    <portlet:param name="mvcRenderCommandName" value="/login/forgot_password" />
                </portlet:actionURL>

                <form action="<%= forgotPasswordURL %>" class="gaurs-form forgot-password active" id="forgotPasswordForm" method="post">
                    <aui:input name="saveLastPath" type="hidden" value="<%= false %>" />
                    <aui:input name="step" type="hidden" value="1" />
                    
                    <div class="gaurs-header">
                        <img src="/documents/d/asset-library-42997/logo-1-1" alt="GAURS Logo">
                        <h4><liferay-ui:message key="Forgot Password" /></h4>
                        <p><liferay-ui:message key="Enter your email to reset your password" /></p>
                    </div>

                    <liferay-ui:error exception="<%= CaptchaConfigurationException.class %>" message="a-captcha-error-occurred-please-contact-an-administrator" />
                    <liferay-ui:error exception="<%= CaptchaException.class %>" message="captcha-verification-failed" />
                    <liferay-ui:error exception="<%= CaptchaTextException.class %>" message="text-verification-failed" />
                    <liferay-ui:error exception="<%= NoSuchUserException.class %>" message='<%= "the-" + TextFormatter.format(HtmlUtil.escape(authType), TextFormatter.K) + "-you-requested-is-not-registered-in-our-database" %>' />
                    <liferay-ui:error exception="<%= RequiredReminderQueryException.class %>" message="you-have-not-configured-a-reminder-query" />
                    <liferay-ui:error exception="<%= SendPasswordException.MustBeEnabled.class %>" message="password-recovery-is-disabled" />
                    <liferay-ui:error exception="<%= UserActiveException.class %>" message="your-account-is-not-active" />
                    <liferay-ui:error exception="<%= UserEmailAddressException.MustNotBeNull.class %>" message="please-enter-an-email-address" />
                    <liferay-ui:error exception="<%= UserEmailAddressException.MustValidate.class %>" message="please-enter-a-valid-email-address" />
                    <liferay-ui:error exception="<%= UserLockoutException.LDAPLockout.class %>" message="this-account-is-locked" />
                    <liferay-ui:error exception="<%= UserReminderQueryException.class %>" message="your-answer-does-not-match-what-is-in-our-database" />

                    <c:if test='<%= SessionMessages.contains(request, "forgotPasswordSent") %>'>
                        <div class="alert alert-success">
                            <liferay-ui:message key="your-request-completed-successfully" />
                        </div>
                    </c:if>

                    <c:choose>
                        <c:when test="<%= user2 == null %>">
                            <%
                            String loginLabel = null;
                            if (authType.equals(CompanyConstants.AUTH_TYPE_EA)) {
                                loginLabel = "email-address";
                            }
                            else if (authType.equals(CompanyConstants.AUTH_TYPE_SN)) {
                                loginLabel = "screen-name";
                            }
                            else if (authType.equals(CompanyConstants.AUTH_TYPE_ID)) {
                                loginLabel = "id";
                            }
                            %>
                            
                            <c:if test="<%= !PrefsPropsUtil.getBoolean(company.getCompanyId(), PropsKeys.USERS_REMINDER_QUERIES_ENABLED, PropsValues.USERS_REMINDER_QUERIES_ENABLED) %>">
                                <portlet:renderURL var="redirectURL">
                                    <portlet:param name="mvcRenderCommandName" value="/login/login" />
                                </portlet:renderURL>
                                <aui:input name="redirect" type="hidden" value="<%= redirectURL %>" />
                            </c:if>
                            
                            <div class="gaurs-form-group">
                                <label for="<portlet:namespace />login"><liferay-ui:message key="<%= loginLabel %>" /></label>
                                <input type="text" class="gaurs-input" id="<portlet:namespace />login" name="<portlet:namespace />login" 
                                    placeholder="<liferay-ui:message key='Enter Your <%= loginLabel %>' />" 
                                    value="<%= login %>" required>
                            </div>
                           
							<c:if test="<%= captchaConfiguration.sendPasswordCaptchaEnabled() %>">
							    <div class="gaurs-form-group">
							        <div class="gaurs-captcha-container">
							            <liferay-captcha:captcha />
							        </div>
							    </div>
							</c:if>
                            
                            <button type="submit" class="gaurs-button">
                                <liferay-ui:message key='<%= PrefsPropsUtil.getBoolean(company.getCompanyId(), PropsKeys.USERS_REMINDER_QUERIES_ENABLED, PropsValues.USERS_REMINDER_QUERIES_ENABLED) ? "Submit" : "send-new-password" %>' />
                            </button>
                        </c:when>
                        <c:when test="<%= user2 != null %>">
                            <aui:input name="step" type="hidden" value="2" />
                            <portlet:renderURL var="redirectURL">
                                <portlet:param name="mvcRenderCommandName" value="/login/login" />
                            </portlet:renderURL>
                            <aui:input name="redirect" type="hidden" value="<%= redirectURL %>" />
                            
                            <c:if test="<%= Validator.isNotNull(user2.getReminderQueryQuestion()) && Validator.isNotNull(user2.getReminderQueryAnswer()) %>">
                                <div class="alert alert-info">
                                    <liferay-ui:message arguments="<%= HtmlUtil.escape(login) %>" key="an-email-will-be-sent-to-x-if-you-can-correctly-answer-the-following-question" translateArguments="<%= false %>" />
                                </div>
                                
                                <div class="gaurs-form-group">
                                    <label for="<portlet:namespace />answer">
                                        <%= HtmlUtil.escape(LanguageUtil.get(request, user2.getReminderQueryQuestion())) %>
                                    </label>
                                    <input type='<%= PrefsPropsUtil.getBoolean(company.getCompanyId(), PropsKeys.USERS_REMINDER_QUERIES_DISPLAY_IN_PLAIN_TEXT, PropsValues.USERS_REMINDER_QUERIES_DISPLAY_IN_PLAIN_TEXT) ? "text" : "password" %>' 
                                        class="gaurs-input" id="<portlet:namespace />answer" name="<portlet:namespace />answer" 
                                        placeholder="<liferay-ui:message key='Enter your answer' />" required>
                                </div>
                            </c:if>
                            
                            <c:choose>
                                <c:when test="<%= PrefsPropsUtil.getBoolean(company.getCompanyId(), PropsKeys.USERS_REMINDER_QUERIES_REQUIRED, PropsValues.USERS_REMINDER_QUERIES_REQUIRED) && !user2.hasReminderQuery() %>">
                                    <div class="alert alert-info">
                                        <liferay-ui:message key="the-password-cannot-be-reset-because-you-have-not-configured-a-reminder-query" />
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <c:if test="<%= reminderAttempts >= 3 %>">
                                        <div class="gaurs-form-group">
                                            <liferay-captcha:captcha />
                                        </div>
                                    </c:if>
                                    
                                    <button type="submit" class="gaurs-button">
                                        <liferay-ui:message key='<%= company.isSendPasswordResetLink() ? "send-password-reset-link" : "send-new-password" %>' />
                                    </button>
                                </c:otherwise>
                            </c:choose>
                        </c:when>
                        <c:otherwise>
                            <div class="alert alert-warning">
                                <liferay-ui:message key="the-system-cannot-send-you-a-new-password-because-you-have-not-provided-an-email-address" />
                            </div>
                        </c:otherwise>
                    </c:choose>

                    <div class="gaurs-link">
                        <a href="<portlet:renderURL windowState="<%= LiferayWindowState.NORMAL.toString() %>" />" id="backToLoginFromForgot">
                            <liferay-ui:message key="Back to Login" />
                        </a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- Success Popup for Password Reset -->
<div class="gaurs-popup" id="passwordResetPopup">
    <div class="gaurs-popup-content">
        <div class="gaurs-popup-icon">
            <i class="fas fa-check-circle"></i>
        </div>
        <h3 class="gaurs-popup-title"><liferay-ui:message key="Password Reset Sent" /></h3>
        <p class="gaurs-popup-message"><liferay-ui:message key="If your email is registered with us, you'll receive a password reset link shortly" /></p>
        <button class="gaurs-popup-button" id="closePasswordPopup">OK</button>
    </div>
</div>

<aui:script>
    // Form switching function
    function switchForms(hideSelector, showSelector) {
        const hideForm = document.querySelector(hideSelector);
        const showForm = document.querySelector(showSelector);

        hideForm.classList.add('gaurs-fade-out');

        setTimeout(() => {
            hideForm.classList.remove('active', 'gaurs-fade-out');
            showForm.classList.add('active');
        }, 500);
    }

    document.getElementById('backToLoginFromForgot').addEventListener('click', function(e) {
        e.preventDefault();
        window.location.href = "<portlet:renderURL windowState="<%= LiferayWindowState.NORMAL.toString() %>" />";
    });

    // Handle form submission
    document.getElementById('forgotPasswordForm').addEventListener('submit', function(event) {
        event.preventDefault();
        
        // Show success popup
        document.getElementById('passwordResetPopup').classList.add('show');
        
        // Submit the form after a delay to allow the user to see the popup
        setTimeout(() => {
            submitForm(document.getElementById('forgotPasswordForm'));
        }, 1000);
    });

    document.getElementById('closePasswordPopup').addEventListener('click', function() {
        document.getElementById('passwordResetPopup').classList.remove('show');
        window.location.href = "<portlet:renderURL windowState="<%= LiferayWindowState.NORMAL.toString() %>" />";
    });
</aui:script>