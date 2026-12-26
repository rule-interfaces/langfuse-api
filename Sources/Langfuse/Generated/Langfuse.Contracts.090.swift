public import Langfuse_Types

extension Langfuse.Path.V2 {
    public struct Dataset: Sendable {
        package let contract: LangfuseContracts.API
        package let datasetName: String
    }
}

extension Langfuse.Path.V2 {
    public func dataset(_ datasetName: String) -> Langfuse.Path.V2.Dataset { .init(contract: contract, datasetName: datasetName) }
}

extension Langfuse.Path.V2.Dataset {
    public func get() async throws(Langfuse.Failure) -> Langfuse.Dataset { try await self.contract.v2.datasets.get(datasetName: self.datasetName) }
}
