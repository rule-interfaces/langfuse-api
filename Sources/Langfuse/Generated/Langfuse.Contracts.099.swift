public import Langfuse_Types

extension Langfuse.Path {
    public struct Feedback: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var feedback: Langfuse.Path.Feedback { .init(contract: contract) }
}

extension Langfuse.Path.Feedback {
    public func create(
        targetType: LangfuseContracts.API.Feedback.Request.Create.TargetType,
        target: String,
        feedback: String,
        goal: String? = nil,
        referenceUrl: String? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.SubmitFeedbackResponse {
        try await self.contract.feedback.create(LangfuseContracts.API.Feedback.Request.Create(targetType: targetType, target: target, feedback: feedback, goal: goal, referenceUrl: referenceUrl))
    }
}
