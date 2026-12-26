public import Langfuse_Types

extension Langfuse.Path {
    public struct Scores: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path {
    public var scores: Langfuse.Path.Scores { .init(contract: contract) }
}

extension Langfuse.Path.Scores {
    public func create(_ request: [Langfuse.CreateScoreRequest]) async throws(Langfuse.Failure) -> Langfuse.CreateScoresResponse { try await self.contract.scores.create(request) }
}
