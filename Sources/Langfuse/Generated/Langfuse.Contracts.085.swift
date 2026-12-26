public import Langfuse_Types

extension Langfuse.Path.V2 {
    public struct EvaluationRules: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.V2 {
    public var evaluationRules: Langfuse.Path.V2.EvaluationRules { .init(contract: contract) }
}

extension Langfuse.Path.V2.EvaluationRules {
    public func list(limit: Int64? = nil, cursor: String? = nil, target: String? = nil) async throws(Langfuse.Failure) -> Langfuse.EvaluationRulesPage {
        try await self.contract.v2.evaluationRules.list(LangfuseContracts.API.V2.EvaluationRules.Request.ListQuery(limit: limit, cursor: cursor, target: target))
    }

    public func create(
        name: String,
        enabled: Bool,
        evaluatorAssignments: [Langfuse.EvaluationRuleEvaluatorAssignmentInput],
        target: LangfuseContracts.API.V2.EvaluationRules.Request.Create.Target? = nil,
        sampling: Double? = nil,
        filter: [Langfuse.EvaluationRuleFilter]? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.EvaluationRule {
        try await self.contract.v2.evaluationRules.create(
            LangfuseContracts.API.V2.EvaluationRules.Request.Create(name: name, enabled: enabled, evaluatorAssignments: evaluatorAssignments, target: target, sampling: sampling, filter: filter)
        )
    }
}
