public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtelScope: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var version: String?
        public var attributes: [Langfuse.OtelAttribute]?

        public init(name: String? = nil, version: String? = nil, attributes: [Langfuse.OtelAttribute]? = nil) {
            self.name = name
            self.version = version
            self.attributes = attributes
        }
    }
}
