package com.gaurs.categories.web.portlet;

import com.gaurs.categories.web.constants.ComGaursCategoriesWebPortletKeys;
import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.liferay.document.library.kernel.service.DLAppServiceUtil;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.theme.ThemeDisplay;
import com.liferay.portal.kernel.util.ParamUtil;
import com.liferay.portal.kernel.util.WebKeys;
import com.liferay.portal.kernel.repository.model.Folder;
import com.liferay.portal.kernel.exception.PortalException;
import com.liferay.portal.kernel.exception.SystemException;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import java.util.List;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
		"javax.portlet.name=" + ComGaursCategoriesWebPortletKeys.COMGAURSCATEGORIESWEB,
		"mvc.command.name=/delete/Category" }, service = MVCResourceCommand.class)
public class DeleteCategoryResourceCommand implements MVCResourceCommand {

	@Override
	public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
			throws PortletException {
		
		long id = ParamUtil.getLong(resourceRequest, "id");
		System.out.println("Deleting category with ID: " + id);
		commonUtilService.deleteApi(id, resourceRequest, commonUtilService.constantsUtil("categories"));
		
		String categoryName = ParamUtil.getString(resourceRequest, "categoryName");
		System.out.println("Deleting folder: " + categoryName);
		
		if (categoryName != null && !categoryName.isEmpty()) {
			deleteFolder(resourceRequest, categoryName);
		}

		return false;
	}

	private void deleteFolder(ResourceRequest resourceRequest, String folderName) {
		try {
			ThemeDisplay themeDisplay = (ThemeDisplay) resourceRequest.getAttribute(WebKeys.THEME_DISPLAY);
			long groupId = themeDisplay.getScopeGroupId();

			long gaursFolderId = getFolderId(groupId, "Gaurs", 0);
			if (gaursFolderId == 0) {
				System.out.println("Gaurs folder not found!");
				return;
			}

			long categoryFolderId = getFolderId(groupId, folderName, gaursFolderId);
			if (categoryFolderId > 0) {
				System.out.println("Folder found inside Gaurs: " + folderName);
				DLAppServiceUtil.deleteFolder(categoryFolderId);
				System.out.println("Folder deleted successfully: " + folderName);
			} else {
				System.out.println("Folder not found inside Gaurs: " + folderName);
			}

		} catch (PortalException | SystemException e) {
			System.out.println("Error deleting folder: " + e.getMessage());
		}
	}

	/**
	 * Get folder ID by name
	 */
	private long getFolderId(long groupId, String folderName, long parentFolderId) {
		try {
			List<Folder> folders = DLAppServiceUtil.getFolders(groupId, parentFolderId);
			for (Folder folder : folders) {
				if (folder.getName().equalsIgnoreCase(folderName)) {
					return folder.getFolderId();
				}
			}
		} catch (Exception e) {
			System.out.println("Error fetching folder ID: " + e.getMessage());
		}
		return 0;
	}

	@Reference
	private ComGaursCommonUtil commonUtilService;
}
