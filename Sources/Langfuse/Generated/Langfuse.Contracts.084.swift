public import JSON
public import Langfuse_Types

extension Langfuse.Path.V2 {
    public struct Datasets: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.V2 {
    public var datasets: Langfuse.Path.V2.Datasets { .init(contract: contract) }
}

extension Langfuse.Path.V2.Datasets {
    public func list(page: Int64? = nil, limit: Int64? = nil) async throws(Langfuse.Failure) -> Langfuse.PaginatedDatasets {
        try await self.contract.v2.datasets.list(LangfuseContracts.API.V2.Datasets.Request.ListQuery(page: page, limit: limit))
    }

    public func create(
        name: String,
        description: String? = nil,
        metadata: JSON? = nil,
        inputSchema: JSON? = nil,
        expectedOutputSchema: JSON? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.Dataset {
        try await self.contract.v2.datasets.create(
            LangfuseContracts.API.V2.Datasets.Request.Create(name: name, description: description, metadata: metadata, inputSchema: inputSchema, expectedOutputSchema: expectedOutputSchema)
        )
    }
}
