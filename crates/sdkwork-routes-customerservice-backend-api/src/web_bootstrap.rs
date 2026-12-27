use std::sync::Arc;

use axum::Router;
use sdkwork_iam_web_adapter::IamWebRequestContextResolver;
use sdkwork_web_axum::{with_web_request_context, WebFrameworkLayer};
use sdkwork_web_core::WebRequestContextProfile;

use crate::http_route_manifest::backend_route_manifest;

pub fn customerservice_backend_api_public_path_prefixes() -> Vec<String> {
    sdkwork_web_bootstrap::infra_public_path_prefixes()
}

pub fn wrap_router_with_web_framework(
    resolver: IamWebRequestContextResolver,
    router: Router,
) -> Router {
    let route_manifest = backend_route_manifest();
    route_manifest
        .validate_public_path_prefixes(&customerservice_backend_api_public_path_prefixes())
        .expect(
            "customerservice backend-api public prefixes must not cover protected manifest routes",
        );

    let layer = WebFrameworkLayer::new(resolver)
        .with_profile(WebRequestContextProfile {
            public_path_prefixes: customerservice_backend_api_public_path_prefixes(),
            ..WebRequestContextProfile::default()
        })
        .with_route_manifest(route_manifest)
        .with_domain_injector(Arc::new(sdkwork_iam_web_adapter::IamAppContextInjector));
    with_web_request_context(router, layer)
}

pub async fn wrap_router_with_web_framework_from_env(router: Router) -> Router {
    let resolver = sdkwork_iam_web_adapter::iam_web_request_context_resolver_from_env().await;
    wrap_router_with_web_framework(resolver, router)
}

pub fn with_backend_request_identity(router: Router) -> Router {
    // Request identity is installed by the hosting Web Framework layer (the
    // standalone wrapper or the composed platform gateway). Never attach a
    // database-less inner layer here: in production it shadows the verified
    // resolver and rejects every dual-token request during deploy admission.
    router
}
