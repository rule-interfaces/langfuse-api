public import Langfuse_Types

extension Langfuse.Path {
    public struct Score: Sendable {
        package let contract: LangfuseContracts.API
        package let scoreId: String
    }
}

extension Langfuse.Path {
    public func score(_ scoreId: String) -> Langfuse.Path.Score { .init(contract: contract, scoreId: scoreId) }
}

extension Langfuse.Path.Score {
    public func delete() async throws(Langfuse.Failure) { try await self.contract.scores.delete(scoreId: self.scoreId) }
}
