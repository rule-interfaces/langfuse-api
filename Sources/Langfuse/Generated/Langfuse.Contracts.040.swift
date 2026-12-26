public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Langfuse_Types

extension LangfuseContracts.API.Scim {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceProviderConfig: ServiceProviderConfig.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Langfuse.Failure) -> Langfuse.ServiceProviderConfig
        }
    }
}

extension LangfuseContracts.API.Scim.ServiceProviderConfig: HTTP.Interface {}

extension LangfuseContracts.API.Scim.ServiceProviderConfig.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/scim/ServiceProviderConfig"
    }
}
