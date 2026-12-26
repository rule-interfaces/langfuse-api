public import Langfuse_Types

extension Langfuse.Path.V2 {
    public struct Evaluators: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.V2 {
    public var evaluators: Langfuse.Path.V2.Evaluators { .init(contract: contract) }
}

extension Langfuse.Path.V2.Evaluators {
    public func list(limit: Int64? = nil, cursor: String? = nil) async throws(Langfuse.Failure) -> Langfuse.EvaluatorsPage {
        try await self.contract.v2.evaluators.list(LangfuseContracts.API.V2.Evaluators.Request.ListQuery(limit: limit, cursor: cursor))
    }

    public func create(_ request: Langfuse.CreateEvaluatorRequest) async throws(Langfuse.Failure) -> Langfuse.Evaluator { try await self.contract.v2.evaluators.create(request) }
}
