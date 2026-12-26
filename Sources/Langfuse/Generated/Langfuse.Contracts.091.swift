public import Langfuse_Types

extension Langfuse.Path.V2 {
    public struct EvaluationRule: Sendable {
        package let contract: LangfuseContracts.API
        package let evaluationRuleId: String
    }
}

extension Langfuse.Path.V2 {
    public func evaluationRule(_ evaluationRuleId: String) -> Langfuse.Path.V2.EvaluationRule { .init(contract: contract, evaluationRuleId: evaluationRuleId) }
}

extension Langfuse.Path.V2.EvaluationRule {
    public func get() async throws(Langfuse.Failure) -> Langfuse.EvaluationRule { try await self.contract.v2.evaluationRules.get(evaluationRuleId: self.evaluationRuleId) }

    public func update(
        name: String? = nil,
        enabled: Bool? = nil,
        sampling: Double? = nil,
        filter: [Langfuse.EvaluationRuleFilter]? = nil,
        evaluatorAssignments: [Langfuse.EvaluationRuleEvaluatorAssignmentInput]? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.EvaluationRule {
        try await self.contract.v2.evaluationRules.update(
            evaluationRuleId: self.evaluationRuleId,
            LangfuseContracts.API.V2.EvaluationRules.Request.Update(name: name, enabled: enabled, sampling: sampling, filter: filter, evaluatorAssignments: evaluatorAssignments)
        )
    }

    public func delete() async throws(Langfuse.Failure) -> Langfuse.DeletedEvaluationRule { try await self.contract.v2.evaluationRules.delete(evaluationRuleId: self.evaluationRuleId) }
}
