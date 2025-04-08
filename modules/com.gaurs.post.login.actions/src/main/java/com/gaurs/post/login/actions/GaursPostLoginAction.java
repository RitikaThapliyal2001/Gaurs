package com.gaurs.post.login.actions;
import com.liferay.portal.kernel.events.ActionException;
import com.liferay.portal.kernel.events.LifecycleAction;
import com.liferay.portal.kernel.events.LifecycleEvent;
import com.liferay.portal.kernel.exception.PortalException;
import com.liferay.portal.kernel.log.Log;
import com.liferay.portal.kernel.log.LogFactoryUtil;
import com.liferay.portal.kernel.model.Role;
import com.liferay.portal.kernel.service.RoleLocalServiceUtil;
import com.liferay.portal.kernel.util.PortalUtil;

import java.io.IOException;
import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.osgi.service.component.annotations.Component;

@Component(
	immediate = true,
	property = {
        "key=login.events.post"
    },
    service = LifecycleAction.class
)
public class GaursPostLoginAction implements LifecycleAction {
	private static Log _log = LogFactoryUtil.getLog(GaursPostLoginAction.class.getName());

    @Override
	public void processLifecycleEvent(LifecycleEvent lifecycleEvent)
		throws ActionException {

        String url = "/group/guest/dashboard"; 
    	long userId = 0;
    	HttpServletRequest request = lifecycleEvent.getRequest();
    	try {
			userId = PortalUtil.getUser(request).getUserId();
			
			List<Role> roles = RoleLocalServiceUtil.getUserRoles(userId);
			
	            for (Role userRole : roles) {
	                if (userRole.getName().contains("Gaur Admin")) {
	                    url = "/group/admin-portal";
	                    break; 
	                }
	            }
	            
	            try {
	            	lifecycleEvent.getResponse().sendRedirect(url);
	            	} catch (IOException e) {
	            	_log.error("processLifecycleEvent ====>>>> "+e.getMessage());
	            	}
			

		} catch (PortalException e) {
			e.printStackTrace();
		}
	}

}
