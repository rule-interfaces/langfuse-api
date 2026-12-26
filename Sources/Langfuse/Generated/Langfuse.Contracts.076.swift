public import Langfuse_Types

extension Langfuse.Path.Organizations {
    public struct ApiKeys: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Organizations {
    public var apiKeys: Langfuse.Path.Organizations.ApiKeys { .init(contract: contract) }
}

extension Langfuse.Path.Organizations.ApiKeys {
    public func list() async throws(Langfuse.Failure) -> Langfuse.OrganizationApiKeysResponse { try await self.contract.organizations.apiKeys.list() }
}
