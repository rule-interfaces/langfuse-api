import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterConfig: Hashable, Sendable, JSON.Coded {
        public var supported: Bool
        @Named("maxResults")
        public var maxResults: Int64

        public init(supported: Bool, maxResults: Int64) {
            self.supported = supported
            self.maxResults = maxResults
        }
    }
}
