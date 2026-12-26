public import Langfuse_Types

extension Langfuse.Path.V2.Evaluator {
    public struct Versions: Sendable {
        package let contract: LangfuseContracts.API
        package let evaluatorId: String
    }
}

extension Langfuse.Path.V2.Evaluator {
    public var versions: Langfuse.Path.V2.Evaluator.Versions { .init(contract: contract, evaluatorId: evaluatorId) }
}

extension Langfuse.Path.V2.Evaluator.Versions {
    public func list(limit: Int64? = nil, cursor: String? = nil) async throws(Langfuse.Failure) -> Langfuse.EvaluatorVersionsPage {
        try await self.contract.v2.evaluators.versions.list(evaluatorId: self.evaluatorId, LangfuseContracts.API.V2.Evaluators.Versions.Request.ListQuery(limit: limit, cursor: cursor))
    }
}
