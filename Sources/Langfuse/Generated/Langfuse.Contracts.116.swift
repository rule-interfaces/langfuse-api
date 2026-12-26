public import Langfuse_Types

extension Langfuse.Path.Scim {
    public struct Schemas: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Scim {
    public var schemas: Langfuse.Path.Scim.Schemas { .init(contract: contract) }
}

extension Langfuse.Path.Scim.Schemas {
    public func list() async throws(Langfuse.Failure) -> Langfuse.SchemasResponse { try await self.contract.scim.schemas.list() }
}
