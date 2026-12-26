public import Langfuse_Types

extension Langfuse {
    public struct Path: Sendable {
        package let contract: LangfuseContracts.API

        public init(_ api: LangfuseContracts.API) { contract = api }
    }
}
