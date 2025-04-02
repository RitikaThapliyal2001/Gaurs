package com.gaurs.ticket.generation.form.web.portlet;

import com.gaurs.common.util.api.ComGaursCommonUtil;
import com.gaurs.ticket.generation.form.web.constants.ComGaursTicketGenerationFormWebPortletKeys;
import com.liferay.portal.kernel.json.JSONArray;
import com.liferay.portal.kernel.json.JSONFactoryUtil;
import com.liferay.portal.kernel.json.JSONObject;
import com.liferay.portal.kernel.portlet.bridges.mvc.MVCResourceCommand;
import com.liferay.portal.kernel.util.Validator;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

import javax.portlet.PortletException;
import javax.portlet.ResourceRequest;
import javax.portlet.ResourceResponse;

import org.osgi.service.component.annotations.Component;
import org.osgi.service.component.annotations.Reference;

@Component(immediate = true, property = {
        "javax.portlet.name=" + ComGaursTicketGenerationFormWebPortletKeys.COMGAURSTICKETGENERATIONFORMWEB,
        "mvc.command.name=/getting/distinct/Data"
}, service = MVCResourceCommand.class)
public class DistinctCatgeoryData implements MVCResourceCommand {

    @Override
    public boolean serveResource(ResourceRequest resourceRequest, ResourceResponse resourceResponse)
            throws PortletException {

        JSONObject responseJSON = JSONFactoryUtil.createJSONObject();
        JSONArray apiResponse = commonUtilService.getApi(resourceRequest, commonUtilService.constantsUtil("Ticket"));

        // Map to store distinct values for each column
        Map<String, Set<String>> distinctValuesMap = new HashMap<>();

        if (Validator.isNotNull(apiResponse)) {
            for (int i = 0; i < apiResponse.length(); i++) {
                JSONObject ticketObj = apiResponse.getJSONObject(i);
                
                // Iterate through all keys in the JSON object
                
                for (String key : ticketObj.keySet()) {
                    String value = ticketObj.getString(key);
                    if (Validator.isNotNull(value)) {
                    	  String titleCaseValue = toTitleCase(value.trim());
                        // Convert value to lowercase before adding to Set (to avoid case-sensitive duplicates)
                        distinctValuesMap.computeIfAbsent(key, k -> new HashSet<>()).add(titleCaseValue);
                    }
                }

            }
        }

        // Convert Map<String, Set<String>> to JSON
        JSONObject distinctFieldsJSON = JSONFactoryUtil.createJSONObject();
        for (Map.Entry<String, Set<String>> entry : distinctValuesMap.entrySet()) {
            JSONArray fieldValuesArray = JSONFactoryUtil.createJSONArray();
            for (String value : entry.getValue()) {
                fieldValuesArray.put(value);
            }
            distinctFieldsJSON.put(entry.getKey(), fieldValuesArray);
        }

        responseJSON.put("data", distinctFieldsJSON);

        try (PrintWriter writer = resourceResponse.getWriter()) {
            writer.write(responseJSON.toString());
        } catch (IOException e) {
            e.printStackTrace();
        }

        return false;
    }
    private String toTitleCase(String value) {
        StringBuilder titleCaseValue = new StringBuilder();
        String[] words = value.split(" ");
        for (String word : words) {
            if (!word.isEmpty()) {
                titleCaseValue.append(word.substring(0, 1).toUpperCase());
                titleCaseValue.append(word.substring(1).toLowerCase());
                titleCaseValue.append(" ");
            }
        }
        return titleCaseValue.toString().trim();
    }

    @Reference
    private ComGaursCommonUtil commonUtilService;
}
