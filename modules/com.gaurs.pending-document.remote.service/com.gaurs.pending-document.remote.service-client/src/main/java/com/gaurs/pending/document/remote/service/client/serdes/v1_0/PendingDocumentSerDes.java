package com.gaurs.pending.document.remote.service.client.serdes.v1_0;

import com.gaurs.pending.document.remote.service.client.dto.v1_0.PendingDocument;
import com.gaurs.pending.document.remote.service.client.json.BaseJSONParser;

import java.text.DateFormat;
import java.text.SimpleDateFormat;

import java.util.Iterator;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.TreeMap;

import javax.annotation.Generated;

/**
 * @author hp
 * @generated
 */
@Generated("")
public class PendingDocumentSerDes {

	public static PendingDocument toDTO(String json) {
		PendingDocumentJSONParser pendingDocumentJSONParser =
			new PendingDocumentJSONParser();

		return pendingDocumentJSONParser.parseToDTO(json);
	}

	public static PendingDocument[] toDTOs(String json) {
		PendingDocumentJSONParser pendingDocumentJSONParser =
			new PendingDocumentJSONParser();

		return pendingDocumentJSONParser.parseToDTOs(json);
	}

	public static String toJSON(PendingDocument pendingDocument) {
		if (pendingDocument == null) {
			return "null";
		}

		StringBuilder sb = new StringBuilder();

		sb.append("{");

		DateFormat liferayToJSONDateFormat = new SimpleDateFormat(
			"yyyy-MM-dd'T'HH:mm:ss'Z'");

		if (pendingDocument.getContentUrl() != null) {
			if (sb.length() > 1) {
				sb.append(", ");
			}

			sb.append("\"contentUrl\": ");

			sb.append("\"");

			sb.append(_escape(pendingDocument.getContentUrl()));

			sb.append("\"");
		}

		if (pendingDocument.getDateCreated() != null) {
			if (sb.length() > 1) {
				sb.append(", ");
			}

			sb.append("\"dateCreated\": ");

			sb.append("\"");

			sb.append(
				liferayToJSONDateFormat.format(
					pendingDocument.getDateCreated()));

			sb.append("\"");
		}

		if (pendingDocument.getDateModified() != null) {
			if (sb.length() > 1) {
				sb.append(", ");
			}

			sb.append("\"dateModified\": ");

			sb.append("\"");

			sb.append(
				liferayToJSONDateFormat.format(
					pendingDocument.getDateModified()));

			sb.append("\"");
		}

		if (pendingDocument.getDownloadUrl() != null) {
			if (sb.length() > 1) {
				sb.append(", ");
			}

			sb.append("\"downloadUrl\": ");

			sb.append("\"");

			sb.append(_escape(pendingDocument.getDownloadUrl()));

			sb.append("\"");
		}

		if (pendingDocument.getFileName() != null) {
			if (sb.length() > 1) {
				sb.append(", ");
			}

			sb.append("\"fileName\": ");

			sb.append("\"");

			sb.append(_escape(pendingDocument.getFileName()));

			sb.append("\"");
		}

		if (pendingDocument.getId() != null) {
			if (sb.length() > 1) {
				sb.append(", ");
			}

			sb.append("\"id\": ");

			sb.append(pendingDocument.getId());
		}

		if (pendingDocument.getStatus() != null) {
			if (sb.length() > 1) {
				sb.append(", ");
			}

			sb.append("\"status\": ");

			sb.append("\"");

			sb.append(pendingDocument.getStatus());

			sb.append("\"");
		}

		if (pendingDocument.getTitle() != null) {
			if (sb.length() > 1) {
				sb.append(", ");
			}

			sb.append("\"title\": ");

			sb.append("\"");

			sb.append(_escape(pendingDocument.getTitle()));

			sb.append("\"");
		}

		if (pendingDocument.getUploaderId() != null) {
			if (sb.length() > 1) {
				sb.append(", ");
			}

			sb.append("\"uploaderId\": ");

			sb.append(pendingDocument.getUploaderId());
		}

		if (pendingDocument.getUploaderName() != null) {
			if (sb.length() > 1) {
				sb.append(", ");
			}

			sb.append("\"uploaderName\": ");

			sb.append("\"");

			sb.append(_escape(pendingDocument.getUploaderName()));

			sb.append("\"");
		}

		sb.append("}");

		return sb.toString();
	}

	public static Map<String, Object> toMap(String json) {
		PendingDocumentJSONParser pendingDocumentJSONParser =
			new PendingDocumentJSONParser();

		return pendingDocumentJSONParser.parseToMap(json);
	}

	public static Map<String, String> toMap(PendingDocument pendingDocument) {
		if (pendingDocument == null) {
			return null;
		}

		Map<String, String> map = new TreeMap<>();

		DateFormat liferayToJSONDateFormat = new SimpleDateFormat(
			"yyyy-MM-dd'T'HH:mm:ss'Z'");

		if (pendingDocument.getContentUrl() == null) {
			map.put("contentUrl", null);
		}
		else {
			map.put(
				"contentUrl", String.valueOf(pendingDocument.getContentUrl()));
		}

		if (pendingDocument.getDateCreated() == null) {
			map.put("dateCreated", null);
		}
		else {
			map.put(
				"dateCreated",
				liferayToJSONDateFormat.format(
					pendingDocument.getDateCreated()));
		}

		if (pendingDocument.getDateModified() == null) {
			map.put("dateModified", null);
		}
		else {
			map.put(
				"dateModified",
				liferayToJSONDateFormat.format(
					pendingDocument.getDateModified()));
		}

		if (pendingDocument.getDownloadUrl() == null) {
			map.put("downloadUrl", null);
		}
		else {
			map.put(
				"downloadUrl",
				String.valueOf(pendingDocument.getDownloadUrl()));
		}

		if (pendingDocument.getFileName() == null) {
			map.put("fileName", null);
		}
		else {
			map.put("fileName", String.valueOf(pendingDocument.getFileName()));
		}

		if (pendingDocument.getId() == null) {
			map.put("id", null);
		}
		else {
			map.put("id", String.valueOf(pendingDocument.getId()));
		}

		if (pendingDocument.getStatus() == null) {
			map.put("status", null);
		}
		else {
			map.put("status", String.valueOf(pendingDocument.getStatus()));
		}

		if (pendingDocument.getTitle() == null) {
			map.put("title", null);
		}
		else {
			map.put("title", String.valueOf(pendingDocument.getTitle()));
		}

		if (pendingDocument.getUploaderId() == null) {
			map.put("uploaderId", null);
		}
		else {
			map.put(
				"uploaderId", String.valueOf(pendingDocument.getUploaderId()));
		}

		if (pendingDocument.getUploaderName() == null) {
			map.put("uploaderName", null);
		}
		else {
			map.put(
				"uploaderName",
				String.valueOf(pendingDocument.getUploaderName()));
		}

		return map;
	}

	public static class PendingDocumentJSONParser
		extends BaseJSONParser<PendingDocument> {

		@Override
		protected PendingDocument createDTO() {
			return new PendingDocument();
		}

		@Override
		protected PendingDocument[] createDTOArray(int size) {
			return new PendingDocument[size];
		}

		@Override
		protected void setField(
			PendingDocument pendingDocument, String jsonParserFieldName,
			Object jsonParserFieldValue) {

			if (Objects.equals(jsonParserFieldName, "contentUrl")) {
				if (jsonParserFieldValue != null) {
					pendingDocument.setContentUrl((String)jsonParserFieldValue);
				}
			}
			else if (Objects.equals(jsonParserFieldName, "dateCreated")) {
				if (jsonParserFieldValue != null) {
					pendingDocument.setDateCreated(
						toDate((String)jsonParserFieldValue));
				}
			}
			else if (Objects.equals(jsonParserFieldName, "dateModified")) {
				if (jsonParserFieldValue != null) {
					pendingDocument.setDateModified(
						toDate((String)jsonParserFieldValue));
				}
			}
			else if (Objects.equals(jsonParserFieldName, "downloadUrl")) {
				if (jsonParserFieldValue != null) {
					pendingDocument.setDownloadUrl(
						(String)jsonParserFieldValue);
				}
			}
			else if (Objects.equals(jsonParserFieldName, "fileName")) {
				if (jsonParserFieldValue != null) {
					pendingDocument.setFileName((String)jsonParserFieldValue);
				}
			}
			else if (Objects.equals(jsonParserFieldName, "id")) {
				if (jsonParserFieldValue != null) {
					pendingDocument.setId(
						Integer.valueOf((String)jsonParserFieldValue));
				}
			}
			else if (Objects.equals(jsonParserFieldName, "status")) {
				if (jsonParserFieldValue != null) {
					pendingDocument.setStatus(
						PendingDocument.Status.create(
							(String)jsonParserFieldValue));
				}
			}
			else if (Objects.equals(jsonParserFieldName, "title")) {
				if (jsonParserFieldValue != null) {
					pendingDocument.setTitle((String)jsonParserFieldValue);
				}
			}
			else if (Objects.equals(jsonParserFieldName, "uploaderId")) {
				if (jsonParserFieldValue != null) {
					pendingDocument.setUploaderId(
						Long.valueOf((String)jsonParserFieldValue));
				}
			}
			else if (Objects.equals(jsonParserFieldName, "uploaderName")) {
				if (jsonParserFieldValue != null) {
					pendingDocument.setUploaderName(
						(String)jsonParserFieldValue);
				}
			}
		}

	}

	private static String _escape(Object object) {
		String string = String.valueOf(object);

		for (String[] strings : BaseJSONParser.JSON_ESCAPE_STRINGS) {
			string = string.replace(strings[0], strings[1]);
		}

		return string;
	}

	private static String _toJSON(Map<String, ?> map) {
		StringBuilder sb = new StringBuilder("{");

		@SuppressWarnings("unchecked")
		Set set = map.entrySet();

		@SuppressWarnings("unchecked")
		Iterator<Map.Entry<String, ?>> iterator = set.iterator();

		while (iterator.hasNext()) {
			Map.Entry<String, ?> entry = iterator.next();

			sb.append("\"");
			sb.append(entry.getKey());
			sb.append("\": ");

			Object value = entry.getValue();

			Class<?> valueClass = value.getClass();

			if (value instanceof Map) {
				sb.append(_toJSON((Map)value));
			}
			else if (valueClass.isArray()) {
				Object[] values = (Object[])value;

				sb.append("[");

				for (int i = 0; i < values.length; i++) {
					sb.append("\"");
					sb.append(_escape(values[i]));
					sb.append("\"");

					if ((i + 1) < values.length) {
						sb.append(", ");
					}
				}

				sb.append("]");
			}
			else if (value instanceof String) {
				sb.append("\"");
				sb.append(_escape(entry.getValue()));
				sb.append("\"");
			}
			else {
				sb.append(String.valueOf(entry.getValue()));
			}

			if (iterator.hasNext()) {
				sb.append(", ");
			}
		}

		sb.append("}");

		return sb.toString();
	}

}