import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptVariableMappingRead: Hashable, Sendable, JSON.Coded {
        public var variable: String
        public var source: String?
        @Named("jsonPath")
        public var jsonPath: String?

        public init(variable: String, source: String? = nil, jsonPath: String? = nil) {
            self.variable = variable
            self.source = source
            self.jsonPath = jsonPath
        }
    }
}
