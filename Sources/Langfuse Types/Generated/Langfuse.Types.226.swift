public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableDashboardMarkdownConfig: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var content: String

        public init(title: String, content: String) {
            self.title = title
            self.content = content
        }
    }
}
