import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicFacetDetail: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var revision: String
        @Named("outputDefinition")
        public var outputDefinition: Langfuse.UnstableTopicFacetOutputDefinition
        @Named("outputConfig")
        public var outputConfig: Langfuse.UnstableTopicFacetOutputConfig
        @Named("automaticProcessing")
        public var automaticProcessing: Bool
        public var id: String
        public var name: String
        public var description: String
        @Named("isBuiltIn")
        public var isBuiltIn: Bool
        public var active: Bool
        @Named("liveMapIds")
        public var liveMapIds: [String]
        public var version: Int64
        public var prompt: String

        public init(
            url: String,
            revision: String,
            outputDefinition: Langfuse.UnstableTopicFacetOutputDefinition,
            outputConfig: Langfuse.UnstableTopicFacetOutputConfig,
            automaticProcessing: Bool,
            id: String,
            name: String,
            description: String,
            isBuiltIn: Bool,
            active: Bool,
            liveMapIds: [String],
            version: Int64,
            prompt: String
        ) {
            self.url = url
            self.revision = revision
            self.outputDefinition = outputDefinition
            self.outputConfig = outputConfig
            self.automaticProcessing = automaticProcessing
            self.id = id
            self.name = name
            self.description = description
            self.isBuiltIn = isBuiltIn
            self.active = active
            self.liveMapIds = liveMapIds
            self.version = version
            self.prompt = prompt
        }
    }
}
