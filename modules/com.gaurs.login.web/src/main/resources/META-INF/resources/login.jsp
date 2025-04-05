<%@ include file="/init.jsp" %>

<c:choose>
    <c:when test="<%= themeDisplay.isSignedIn() %>">
        <%
        String signedInAs = HtmlUtil.escape(user.getFullName());
        if (themeDisplay.isShowMyAccountIcon() && (themeDisplay.getURLMyAccount() != null)) {
            String myAccountURL = String.valueOf(themeDisplay.getURLMyAccount());
            signedInAs = "<a class=\"signed-in\" href=\"" + HtmlUtil.escape(myAccountURL) + "\">" + signedInAs + "</a>";
        }
        %>
        <div class="signed-in-container">
            <div class="alert alert-info">
                <liferay-ui:message arguments="<%= signedInAs %>" key="you-are-signed-in-as-x" translateArguments="<%= false %>" />
            </div>
            <div class="text-center">
                <a href="<%= themeDisplay.getURLSignOut() %>" class="btn btn-primary">
                    <liferay-ui:message key="sign-out" />
                </a>
            </div>
        </div>
    </c:when>
    <c:otherwise>
        <%
        String formName = "loginForm";
        if (windowState.equals(LiferayWindowState.EXCLUSIVE)) {
            formName += "Modal";
        }
        String redirect = ParamUtil.getString(request, "redirect");
        String login = (String)SessionErrors.get(renderRequest, "login");
        if (Validator.isNull(login)) {
            login = LoginUtil.getLogin(request, "login", company);
        }
        String password = StringPool.BLANK;
        boolean rememberMe = ParamUtil.getBoolean(request, "rememberMe");
        if (Validator.isNull(authType)) {
            authType = company.getAuthType();
        }
        %>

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

        .outer-main{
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
            width: 100%;
            border-radius: 16px;
            box-shadow: var(--shadow);
            height: 760px;
            margin:auto;
        }

        .gaurs-image-container {
            flex: 1;
            display: flex;
            justify-content: center;
            padding: 20px;
            position: relative;
            overflow: hidden;
        }

        .gaurs-image {
            width: 100%;
            height: 100%;
            object-fit: fill;
            object-position: center;
            border-radius: 20px;
        }


        .gaurs-content {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 10px;
        }

        .gaurs-form-container {
            width: 100%;
            max-width: 495px;
            position: relative;
        }

.gaurs-form {
    width: 100%;
    display: none;
    border-radius: 16px;
    padding: 30px;
      position: relative;
      transform: translateY(0);
      opacity: 1;
      transition: var(--transition);
}

.gaurs-form.active {
    display: block;
    animation: fadeIn 0.5s ease;
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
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

.gaurs-password-container {
    position: relative;
}

.gaurs-eye-button {
    position: absolute;
    right: 12px;
    top: 50%;
    transform: translateY(-50%);
    background: none;
    border: none;
    color: var(--text-light);
    cursor: pointer;
    padding: 5px;
    font-size: 16px;
}

.gaurs-checkbox-container {
    display: flex;
    align-items: center;
    margin-bottom: 25px;
}

.gaurs-checkbox-container input[type="checkbox"] {
    margin-right: 10px;
    width: 16px;
    height: 16px;
    accent-color: var(--primary-color);
}

.gaurs-checkbox-container label {
    font-size: 14px;
    color: var(--text-light);
    cursor: pointer;
    margin-bottom:0px;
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

.gaurs-divider {
    display: flex;
    align-items: center;
    margin: 25px 0;
    color: var(--text-light);
    font-size: 14px;
}

.gaurs-divider::before,
.gaurs-divider::after {
    content: "";
    flex: 1;
    border-bottom: 1px solid var(--border-color);
}

.gaurs-divider::before {
    margin-right: 10px;
}

.gaurs-divider::after {
    margin-left: 10px;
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

.gaurs-close-button {
   position: absolute;
    top: 20px;
    right: -60px;
    background: none;
    border: none;
    font-size: 22px;
    color: var(--text-light);
    cursor: pointer;
    transition: var(--transition);
    width: 50px;
    height: 50px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
}

.gaurs-close-button:hover {
    color: var(--text-color);
    background-color: rgba(0, 0, 0, 0.05);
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
           
            .signed-in-container {
                max-width: 500px;
                margin: 50px auto;
                padding: 20px;
                text-align: center;
            }
            
            .signed-in-container .alert {
                margin-bottom: 20px;
            }
        </style>

        <div class="outer-main">
            <div class="gaurs-wrapper">
                <div class="gaurs-image-container">
                    <img src="/documents/d/asset-library-42997/admin-log-in" alt="GAURS Admin Login" class="gaurs-image">
                </div>
                <div class="gaurs-content">
                    <div class="gaurs-form-container">
                        <!-- Login Form -->
                        <portlet:actionURL name="/login/login" secure="<%= request.isSecure() %>" var="loginURL">
                            <portlet:param name="mvcRenderCommandName" value="/login/login" />
                        </portlet:actionURL>

                        <form action="<%= loginURL %>" class="gaurs-form email-info active" id="loginForm" method="post" name="<%= formName %>" autocomplete='<%= PropsValues.COMPANY_SECURITY_LOGIN_FORM_AUTOCOMPLETE ? "on" : "off" %>'>
                            <aui:input name="saveLastPath" type="hidden" value="<%= false %>" />
                            <aui:input name="redirect" type="hidden" value="<%= redirect %>" />
                            <aui:input name="doActionAfterLogin" type="hidden" value="<%= portletName.equals(PortletKeys.FAST_LOGIN) ? true : false %>" />

                            <div class="gaurs-header">
                                <img src="/documents/d/asset-library-42997/logo-1-1" alt="GAURS Logo">
                                <h4><liferay-ui:message key="Welcome to GAURS" /></h4>
                                <p><liferay-ui:message key="Log in now for exclusive access!" /></p>
                            </div>

                            <div class="inline-alert-container lfr-alert-container"></div>
                            
                            <c:choose>
                                <c:when test='<%= SessionMessages.contains(request, "forgotPasswordSent") %>'>
                                    <div class="alert alert-success">
                                        <liferay-ui:message key="your-request-completed-successfully" />
                                    </div>
                                </c:when>
                                <c:when test='<%= SessionMessages.contains(request, "userAdded") %>'>
                                    <%
                                    String userEmailAddress = (String)SessionMessages.get(request, "userAdded");
                                    %>
                                    <div class="alert alert-success">
                                        <liferay-ui:message key="thank-you-for-creating-an-account" />
                                        <c:if test="<%= company.isStrangersVerify() %>">
                                            <liferay-ui:message arguments="<%= HtmlUtil.escape(userEmailAddress) %>" key="your-email-verification-code-was-sent-to-x" translateArguments="<%= false %>" />
                                        </c:if>
                                        <c:if test="<%= PrefsPropsUtil.getBoolean(company.getCompanyId(), PropsKeys.ADMIN_EMAIL_USER_ADDED_ENABLED) %>">
                                            <c:choose>
                                                <c:when test="<%= PrefsPropsUtil.getBoolean(company.getCompanyId(), PropsKeys.LOGIN_CREATE_ACCOUNT_ALLOW_CUSTOM_PASSWORD, PropsValues.LOGIN_CREATE_ACCOUNT_ALLOW_CUSTOM_PASSWORD) %>">
                                                    <liferay-ui:message key="use-your-password-to-login" />
                                                </c:when>
                                                <c:otherwise>
                                                    <liferay-ui:message arguments="<%= HtmlUtil.escape(userEmailAddress) %>" key="you-can-set-your-password-following-instructions-sent-to-x" translateArguments="<%= false %>" />
                                                </c:otherwise>
                                            </c:choose>
                                        </c:if>
                                    </div>
                                </c:when>
                                <c:when test='<%= SessionMessages.contains(request, "userPending") %>'>
                                    <%
                                    String userEmailAddress = (String)SessionMessages.get(request, "userPending");
                                    %>
                                    <div class="alert alert-success">
                                        <liferay-ui:message arguments="<%= HtmlUtil.escape(userEmailAddress) %>" key="thank-you-for-creating-an-account.-you-will-be-notified-via-email-at-x-when-your-account-has-been-approved" translateArguments="<%= false %>" />
                                    </div>
                                </c:when>
                            </c:choose>
                            
                            <c:if test="<%= PropsValues.SESSION_ENABLE_PERSISTENT_COOKIES && PropsValues.SESSION_TEST_COOKIE_SUPPORT %>">
                                <div class="alert alert-danger" id="<portlet:namespace />cookieDisabled" style="display: none;">
                                    <liferay-ui:message key="authentication-failed-please-enable-browser-cookies" />
                                </div>
                            </c:if>
                            
                            <c:choose>
                                <c:when test="<%= company.isSendPasswordResetLink() %>">
                                    <liferay-ui:error exception="<%= AuthException.class %>" message="authentication-failed-due-to-incorrect-credentials-or-account-lockout" />
                                </c:when>
                                <c:otherwise>
                                    <liferay-ui:error exception="<%= AuthException.class %>" message="authentication-failed" />
                                </c:otherwise>
                            </c:choose>
                            
                            <liferay-ui:error exception="<%= CompanyMaxUsersException.class %>" message="unable-to-log-in-because-the-maximum-number-of-users-has-been-reached" />
                            <liferay-ui:error exception="<%= CookieNotSupportedException.class %>" message="authentication-failed-please-enable-browser-cookies" />
                            <liferay-ui:error exception="<%= NoSuchUserException.class %>" message="authentication-failed" />
                            <liferay-ui:error exception="<%= PasswordExpiredException.class %>" message="your-password-has-expired" />
                            <liferay-ui:error exception="<%= UserEmailAddressException.MustNotBeNull.class %>" message="please-enter-an-email-address" />
                            <liferay-ui:error exception="<%= UserLockoutException.LDAPLockout.class %>" message="this-account-is-locked" />
                            
                            <c:choose>
                                <c:when test="<%= company.isSendPasswordResetLink() %>">
                                    <liferay-ui:error exception="<%= UserLockoutException.PasswordPolicyLockout.class %>" message="authentication-failed-due-to-incorrect-credentials-or-account-lockout" />
                                </c:when>
                                <c:otherwise>
                                    <liferay-ui:error exception="<%= UserLockoutException.PasswordPolicyLockout.class %>" message="authentication-failed" />
                                </c:otherwise>
                            </c:choose>
                            
                            <liferay-ui:error exception="<%= UserPasswordException.class %>" message="authentication-failed" />
                            <liferay-ui:error exception="<%= UserScreenNameException.MustNotBeNull.class %>" message="the-screen-name-cannot-be-blank" />

                            <div class="gaurs-form-group">
                                <label for="<portlet:namespace />login">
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
                                    <liferay-ui:message key="<%= loginLabel %>" />
                                </label>
                                <input type="text" class="gaurs-input" id="<portlet:namespace />login" name="<portlet:namespace />login" placeholder="<liferay-ui:message key='Enter Your ${loginLabel}' />" value="<%= HtmlUtil.escapeAttribute(login) %>" required>
                            </div>

                            <div class="gaurs-form-group">
                                <label for="<portlet:namespace />password"><liferay-ui:message key="password" /></label>
                                <div class="gaurs-password-container">
                                    <input type="password" class="gaurs-input" id="<portlet:namespace />password" name="<portlet:namespace />password" placeholder="<liferay-ui:message key='Enter Your Password' />" required>
                                    <button type="button" id="togglePassword" class="gaurs-eye-button">
                                        <i class="far fa-eye"></i>
                                    </button>
                                </div>
                                <span id="<portlet:namespace />passwordCapsLockSpan" style="display: none;"><liferay-ui:message key="caps-lock-is-on" /></span>
                            </div>

                            <c:if test="<%= company.isAutoLogin() %>">
                                <div class="gaurs-checkbox-container">
                                    <input type="checkbox" id="<portlet:namespace />rememberMe" name="<portlet:namespace />rememberMe" <%= rememberMe ? "checked" : "" %>>
                                    <label for="<portlet:namespace />rememberMe"><liferay-ui:message key="remember-me" /></label>
                                </div>
                            </c:if>

                            <button type="submit" class="gaurs-button"><liferay-ui:message key="sign-in" /></button>

                            <div class="gaurs-link">
                                <a href="<portlet:renderURL windowState="<%= LiferayWindowState.EXCLUSIVE.toString() %>">
                                    <portlet:param name="mvcRenderCommandName" value="/login/forgot_password" />
                                </portlet:renderURL>" id="forgotPassword"><liferay-ui:message key="forgot-password" /></a>
                            </div>

                            <div class="gaurs-divider">or</div>

                            <div class="gaurs-link">
                                <a href="#" id="raiseTicket"><liferay-ui:message key="Unable to login? Raise a ticket" /></a>
                            </div>
                        </form>

                        <!-- Ticket Form -->
                        <form class="gaurs-form ticket-details" id="ticketForm">
                            <button type="button" class="gaurs-close-button" id="closeTicketForm">
                                <i class="fas fa-times"></i>
                            </button>

                            <div class="gaurs-header">
                                 <img src="/documents/d/asset-library-42997/logo-1-1" alt="GAURS Logo">
                                <h4><liferay-ui:message key="Submit a Ticket" /></h4>
                                <p><liferay-ui:message key="We'll get back to you shortly" /></p>
                            </div>

                            <div class="gaurs-form-group">
                                <label for="name"><liferay-ui:message key="Full Name" /></label>
                                <input type="text" class="gaurs-input" id="name" placeholder="<liferay-ui:message key='Enter Your Full Name' />" required>
                            </div>

                            <div class="gaurs-form-group">
                                <label for="emailTicket"><liferay-ui:message key="Email Address" /></label>
                                <input type="email" class="gaurs-input" id="emailTicket" placeholder="<liferay-ui:message key='Email Address' />" required>
                            </div>

                            <div class="gaurs-form-group">
                                <label for="department"><liferay-ui:message key="Department" /></label>
                                <select id="department" class="gaurs-input" required>
                                    <option value="" disabled selected><liferay-ui:message key="Please Select Department" /></option>
                                    <option value="HR">HR</option>
                                    <option value="IT">IT</option>
                                    <option value="Finance"><liferay-ui:message key="finance" /></option>
                                    <option value="Marketing"><liferay-ui:message key="marketing" /></option>
                                    <option value="Sales"><liferay-ui:message key="sales" /></option>
                                </select>
                            </div>

                            <div class="gaurs-form-group">
                                <label for="ticketTitle"><liferay-ui:message key="Ticket Title" /></label>
                                <input type="text" class="gaurs-input" id="ticketTitle" placeholder="<liferay-ui:message key='Briefly Describe Your Issue' />" required>
                            </div>
                            <button type="submit" class="gaurs-button"><liferay-ui:message key="Submit Ticket" /></button>

                            <div class="gaurs-link">
                                <a href="#" id="backToLoginFromTicket"><liferay-ui:message key="Back to Login" /></a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <!-- Success Popup for Ticket -->
        <div class="gaurs-popup" id="successPopup">
            <div class="gaurs-popup-content">
                <div class="gaurs-popup-icon">
                    <i class="fas fa-check-circle"></i>
                </div>
                <h3 class="gaurs-popup-title"><liferay-ui:message key="Ticket Submitted!" /></h3>
                <p class="gaurs-popup-message"><liferay-ui:message key="Your ticket has been submitted successfully. Our team will review it and get back to you within 24 hours." /></p>
                <button class="gaurs-popup-button" id="closePopup">OK</button>
            </div>
        </div>

        <aui:script use="liferay-form">
            // Toggle password visibility
            document.getElementById('togglePassword').addEventListener('click', function () {
                const passwordField = document.getElementById('<portlet:namespace />password');
                const icon = this.querySelector('i');

                if (passwordField.type === 'password') {
                    passwordField.type = 'text';
                    icon.classList.remove('fa-eye');
                    icon.classList.add('fa-eye-slash');
                } else {
                    passwordField.type = 'password';
                    icon.classList.remove('fa-eye-slash');
                    icon.classList.add('fa-eye');
                }
            });

            // Form switching function
            function switchForms(hideSelector, showSelector) {
                const hideForm = document.querySelector(hideSelector);
                const showForm = document.querySelector(showSelector);

                hideForm.classList.remove('active');
                showForm.classList.add('active');
            }

            // Event listeners for navigation between forms
            document.getElementById('raiseTicket').addEventListener('click', function (e) {
                e.preventDefault();
                switchForms('#loginForm', '#ticketForm');
            });

            document.getElementById('backToLoginFromTicket').addEventListener('click', function (e) {
                e.preventDefault();
                switchForms('#ticketForm', '#loginForm');
            });

            document.getElementById('closeTicketForm').addEventListener('click', function (e) {
                e.preventDefault();
                switchForms('#ticketForm', '#loginForm');
            });

            // Form submission handlers
            document.getElementById('ticketForm').addEventListener('submit', function (e) {
                e.preventDefault();
                document.getElementById('successPopup').classList.add('show');
                this.reset();
            });

            // Popup close handlers
            document.getElementById('closePopup').addEventListener('click', function () {
                document.getElementById('successPopup').classList.remove('show');
                switchForms('#ticketForm', '#loginForm');
            });

            // Login form submission
            document.getElementById('loginForm').addEventListener('submit', function (e) {
                e.preventDefault();
                
                <c:if test="<%= PropsValues.SESSION_ENABLE_PERSISTENT_COOKIES && PropsValues.SESSION_TEST_COOKIE_SUPPORT %>">
                    if (!navigator.cookieEnabled) {
                        document.getElementById('<portlet:namespace />cookieDisabled').style.display = '';
                        return;
                    }
                </c:if>

                <c:if test="<%= Validator.isNotNull(redirect) %>">
                    var redirect = document.getElementById('<portlet:namespace />redirect');
                    if (redirect) {
                        redirect.value = redirect.value + window.location.hash;
                    }
                </c:if>

                submitForm(document.getElementById('loginForm'));
            });

            // Caps lock detection
            document.getElementById('<portlet:namespace />password').addEventListener('keypress', function (event) {
                Liferay.Util.showCapsLock(
                    event,
                    '<portlet:namespace />passwordCapsLockSpan'
                );
            });
        </aui:script>
    </c:otherwise>
</c:choose>