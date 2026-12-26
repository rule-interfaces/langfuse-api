public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangfuseContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scim: Scim.Interface, Sendable {
        public protocol Interface {
            var serviceProviderConfig: LangfuseContracts.API.Scim.ServiceProviderConfig { get }
            var resourceTypes: LangfuseContracts.API.Scim.ResourceTypes { get }
            var schemas: LangfuseContracts.API.Scim.Schemas { get }
            var users: LangfuseContracts.API.Scim.Users { get }
            var groups: LangfuseContracts.API.Scim.Groups { get }
        }
    }
}

extension LangfuseContracts.API.Scim: HTTP.Interface {}
