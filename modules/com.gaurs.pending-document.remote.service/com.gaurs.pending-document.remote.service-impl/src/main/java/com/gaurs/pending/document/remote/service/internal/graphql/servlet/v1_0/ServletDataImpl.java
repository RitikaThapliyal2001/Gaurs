package com.gaurs.pending.document.remote.service.internal.graphql.servlet.v1_0;

import com.gaurs.pending.document.remote.service.internal.graphql.mutation.v1_0.Mutation;
import com.gaurs.pending.document.remote.service.internal.graphql.query.v1_0.Query;

import com.liferay.portal.vulcan.graphql.servlet.ServletData;

import javax.annotation.Generated;

import org.osgi.framework.BundleContext;
import org.osgi.service.component.annotations.Activate;
import org.osgi.service.component.annotations.Component;

/**
 * @author hp
 * @generated
 */
@Component(immediate = true, service = ServletData.class)
@Generated("")
public class ServletDataImpl implements ServletData {

	@Activate
	public void activate(BundleContext bundleContext) {
	}

	@Override
	public Mutation getMutation() {
		return new Mutation();
	}

	@Override
	public String getPath() {
		return "/com.gaurs.pending-document.remote.service-graphql/v1_0";
	}

	@Override
	public Query getQuery() {
		return new Query();
	}

}