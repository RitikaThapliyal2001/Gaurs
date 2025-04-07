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

<portlet:actionURL name="/login/forgot_password" var="forgotPasswordURL">
    <portlet:param name="mvcRenderCommandName" value="/login/forgot_password" />
</portlet:actionURL>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<style>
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
    --transition: all 0.3s ease;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Poppins', sans-serif;
}

.portlet {
    margin-bottom: 0;
}

.outer-main {
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 20px;
    background-color: #f8f9fa;
}

.gaurs-wrapper {
    display: flex;
    color: var(--text-color);
    max-width: 1200px;
    margin: auto;
    width: 100%;
    border-radius: 16px;
    box-shadow: var(--shadow);
    overflow: hidden;
    background: white;
}

.gaurs-image-container {
    flex: 1;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 40px;
    background-color: #f5f5f5;
}

.gaurs-image {
    width: 100%;
    height: auto;
    max-height: 500px;
    object-fit: contain;
}

.gaurs-content {
    flex: 1;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 60px 40px;
}

.gaurs-form-container {
    width: 100%;
    max-width: 400px;
}

.gaurs-form {
    width: 100%;
}

.gaurs-header {
    margin-bottom: 30px;
    text-align: center;
}

.gaurs-header img {
    width: 120px;
    height: auto;
    margin-bottom: 20px;
}

.gaurs-header h4 {
    font-size: 24px;
    font-weight: 600;
    color: var(--dark-color);
    margin-bottom: 8px;
}

.gaurs-header p {
    font-size: 14px;
    color: var(--text-light);
    font-weight: 400;
}

.gaurs-form-group {
    margin-bottom: 20px;
}

.gaurs-form-group label {
    display: block;
    font-size: 14px;
    font-weight: 500;
    margin-bottom: 8px;
    color: var(--text-color);
}

.gaurs-input {
    height: 48px;
    border: 1px solid var(--border-color);
    border-radius: 8px;
    padding: 12px 16px;
    font-size: 14px;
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
    font-size: 15px;
    font-weight: 600;
    width: 100%;
    cursor: pointer;
    transition: var(--transition);
    margin-top: 10px;
}

.gaurs-button:hover {
    background-color: var(--dark-color);
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(46, 125, 50, 0.2);
}

.gaurs-link {
    text-align: center;
    margin-top: 20px;
}

.gaurs-link a {
    color: var(--primary-color);
    text-decoration: none;
    font-weight: 500;
    font-size: 14px;
    transition: var(--transition);
}

.gaurs-link a:hover {
    text-decoration: underline;
    color: var(--dark-color);
}

/* Alert Styles */
.alert {
    padding: 12px 16px;
    margin-bottom: 20px;
    border-radius: 8px;
    font-size: 14px;
    line-height: 1.5;
}

.alert-info {
    background-color: #e7f4ff;
    color: #0062cc;
    border-left: 4px solid #0062cc;
}

/* Captcha Container Styles */
.gaurs-captcha-container {
    margin-bottom: 20px;
}

.gaurs-captcha-container .captcha {
    display: flex;
    justify-content: center;
}

.gaurs-captcha-container img.captcha {
    max-width: 100%;
    height: auto;
    border: 1px solid var(--border-color);
    border-radius: 8px;
    padding: 10px;
    background-color: #f9f9f9;
    margin-bottom: 10px;
}

.gaurs-captcha-container .refresh {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    color: var(--primary-color);
    text-decoration: none;
    font-size: 13px;
    margin-top: 5px;
    transition: var(--transition);
}

.gaurs-captcha-container .refresh:hover {
    text-decoration: underline;
    color: var(--dark-color);
}

.gaurs-captcha-container .lexicon-icon {
    height: 26px;
    width: 35px;
    margin-bottom: 30px;
}

.gaurs-captcha-container .form-group {
    margin-bottom: 0;
}

.gaurs-captcha-container .form-control {
    height: 48px;
    border: 1px solid var(--border-color);
    border-radius: 8px;
    padding: 12px 16px;
    font-size: 14px;
    width: 100%;
    margin-top: 10px;
}

.gaurs-captcha-container .control-label {
    font-size: 14px;
    font-weight: 500;
    color: var(--text-color);
    margin-bottom: 8px;
    display: block;
}

@media (max-width: 992px) {
    .gaurs-wrapper {
        flex-direction: column;
    }
    
    .gaurs-image-container {
        padding: 30px;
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
    
    .outer-main {
        padding: 15px;
    }
}
</style>


                <aui:form action="<%= forgotPasswordURL %>" method="post" name="fm" cssClass="gaurs-form">
                    <aui:input name="saveLastPath" type="hidden" value="<%= false %>" />
                    
                    <div class="gaurs-header">
                        <img src="/documents/d/asset-library-42997/logo-1-1" alt="Company Logo">
                        <h4><liferay-ui:message key="Forgot Password" /></h4>
                        <p><liferay-ui:message key="Enter your Email to Reset your Password" /></p>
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

                    <c:choose>
                        <c:when test="<%= user2 == null %>">
                            <aui:input name="step" type="hidden" value="1" />
                            
                            <c:if test="<%= !PrefsPropsUtil.getBoolean(company.getCompanyId(), PropsKeys.USERS_REMINDER_QUERIES_ENABLED, PropsValues.USERS_REMINDER_QUERIES_ENABLED) %>">
                                <portlet:renderURL var="redirectURL">
                                    <portlet:param name="mvcRenderCommandName" value="/login/login" />
                                </portlet:renderURL>
                                <aui:input name="redirect" type="hidden" value="<%= redirectURL %>" />
                            </c:if>
                            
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
                            
                            <div class="gaurs-form-group">
                                <label for="<portlet:namespace />login"><liferay-ui:message key="<%= loginLabel %>" /></label>
                                <aui:input label="" name="login" required="<%= true %>" cssClass="gaurs-input" value="<%= login %>" />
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
                                    <aui:input label="" name="answer" type='<%= PrefsPropsUtil.getBoolean(company.getCompanyId(), PropsKeys.USERS_REMINDER_QUERIES_DISPLAY_IN_PLAIN_TEXT, PropsValues.USERS_REMINDER_QUERIES_DISPLAY_IN_PLAIN_TEXT) ? "text" : "password" %>' 
                                        cssClass="gaurs-input" />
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
                                            <div class="gaurs-captcha-container">
                                                <liferay-captcha:captcha />
                                            </div>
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
                        <a href="<portlet:renderURL windowState="<%= LiferayWindowState.NORMAL.toString() %>"><portlet:param name="mvcRenderCommandName" value="/login/login" /></portlet:renderURL>">
                            <liferay-ui:message key="Back to Login" />
                        </a>
                    </div>
                </aui:form>
<aui:script use="aui-base">
    document.addEventListener('DOMContentLoaded', function() {
        // Handle captcha refresh
        var refreshCaptcha = function(event) {
            event.preventDefault();
            
            var captchaImg = document.querySelector('.gaurs-captcha-container img.captcha');
            if (captchaImg) {
                var src = captchaImg.src;
                captchaImg.src = src.replace(/\bt=\d+/, 't=' + Date.now());
                
                // Clear the input field
                var captchaInput = document.querySelector('.gaurs-captcha-container input[name$="captchaText"]');
                if (captchaInput) {
                    captchaInput.value = '';
                }
            }
        };
        
        // Attach to all refresh links
        var refreshLinks = document.querySelectorAll('.gaurs-captcha-container .refresh a');
        refreshLinks.forEach(function(link) {
            link.addEventListener('click', refreshCaptcha);
        });
        
        // Handle back to login link
        var backToLoginLink = document.querySelector('.gaurs-link a');
        if (backToLoginLink) {
            backToLoginLink.addEventListener('click', function(e) {
                e.preventDefault();
                window.location.href = "<portlet:renderURL windowState="<%= LiferayWindowState.NORMAL.toString() %>"><portlet:param name="mvcRenderCommandName" value="/login/login" /></portlet:renderURL>";
            });
        }
    });
</aui:script>