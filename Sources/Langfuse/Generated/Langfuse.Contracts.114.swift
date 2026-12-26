public import Langfuse_Types

extension Langfuse.Path.Scim {
    public struct ServiceProviderConfig: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Scim {
    public var serviceProviderConfig: Langfuse.Path.Scim.ServiceProviderConfig { .init(contract: contract) }
}

extension Langfuse.Path.Scim.ServiceProviderConfig {
    public func get() async throws(Langfuse.Failure) -> Langfuse.ServiceProviderConfig { try await self.contract.scim.serviceProviderConfig.get() }
}
