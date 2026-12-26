public import Langfuse_Types

extension Langfuse.Path.V2 {
    public struct Evaluator: Sendable {
        package let contract: LangfuseContracts.API
        package let evaluatorId: String
    }
}

extension Langfuse.Path.V2 {
    public func evaluator(_ evaluatorId: String) -> Langfuse.Path.V2.Evaluator { .init(contract: contract, evaluatorId: evaluatorId) }
}

extension Langfuse.Path.V2.Evaluator {
    public func get() async throws(Langfuse.Failure) -> Langfuse.Evaluator { try await self.contract.v2.evaluators.get(evaluatorId: self.evaluatorId) }

    public func update(_ request: Langfuse.UpdateEvaluatorRequest) async throws(Langfuse.Failure) -> Langfuse.Evaluator {
        try await self.contract.v2.evaluators.update(evaluatorId: self.evaluatorId, request)
    }

    public func delete() async throws(Langfuse.Failure) -> Langfuse.DeletedEvaluator { try await self.contract.v2.evaluators.delete(evaluatorId: self.evaluatorId) }
}
