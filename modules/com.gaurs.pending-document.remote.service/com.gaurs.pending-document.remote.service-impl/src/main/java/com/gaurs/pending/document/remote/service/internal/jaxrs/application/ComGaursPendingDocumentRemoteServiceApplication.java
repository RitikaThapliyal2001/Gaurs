package com.gaurs.pending.document.remote.service.internal.jaxrs.application;

import javax.annotation.Generated;

import javax.ws.rs.core.Application;

import org.osgi.service.component.annotations.Component;

/**
 * @author hp
 * @generated
 */
@Component(
	property = {
		"liferay.jackson=false",
		"osgi.jaxrs.application.base=/com.gaurs.pending-document.remote.service",
		"osgi.jaxrs.extension.select=(osgi.jaxrs.name=Liferay.Vulcan)",
		"osgi.jaxrs.name=ComGaursPendingDocumentRemoteService"
	},
	service = Application.class
)
@Generated("")
public class ComGaursPendingDocumentRemoteServiceApplication
	extends Application {
}