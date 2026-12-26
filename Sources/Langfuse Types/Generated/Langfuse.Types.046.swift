import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyList: Hashable, Sendable, JSON.Coded {
        @Named("apiKeys")
        public var apiKeys: [Langfuse.ApiKeySummary]

        public init(apiKeys: [Langfuse.ApiKeySummary]) {
            self.apiKeys = apiKeys
        }
    }
}
