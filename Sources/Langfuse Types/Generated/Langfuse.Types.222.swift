import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegacyPromptVariableMapping: Hashable, Sendable, JSON.Coded {
        @Named("mappingType")
        public let mappingType: Langfuse.LegacyPromptVariableMapping.MappingType
        public var variable: String
        @Named("langfuseObject")
        public var langfuseObject: Langfuse.LegacyPromptVariableMapping.LangfuseObject
        public var source: String
        @Named("objectName")
        public var objectName: String?
        @Named("jsonPath")
        public var jsonPath: String?

        public init(variable: String, langfuseObject: Langfuse.LegacyPromptVariableMapping.LangfuseObject, source: String, objectName: String? = nil, jsonPath: String? = nil) {
            self.variable = variable
            self.langfuseObject = langfuseObject
            self.source = source
            self.objectName = objectName
            self.jsonPath = jsonPath
            self.mappingType = .legacy
        }

        private init(
            mappingType: Langfuse.LegacyPromptVariableMapping.MappingType,
            variable: String,
            langfuseObject: Langfuse.LegacyPromptVariableMapping.LangfuseObject,
            source: String,
            objectName: String?,
            jsonPath: String?
        ) {
            self.mappingType = mappingType
            self.variable = variable
            self.langfuseObject = langfuseObject
            self.source = source
            self.objectName = objectName
            self.jsonPath = jsonPath
        }
    }
}

extension Langfuse.LegacyPromptVariableMapping.MappingType {
    public var description: String { rawValue }
}

extension Langfuse.LegacyPromptVariableMapping.LangfuseObject {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "trace": .trace
            case "span": .span
            case "generation": .generation
            case "event": .event
            case "agent": .agent
            case "tool": .tool
            case "chain": .chain
            case "retriever": .retriever
            case "evaluator": .evaluator
            case "embedding": .embedding
            case "guardrail": .guardrail
            case "dataset_item": .datasetItem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trace: "trace"
        case .span: "span"
        case .generation: "generation"
        case .event: "event"
        case .agent: "agent"
        case .tool: "tool"
        case .chain: "chain"
        case .retriever: "retriever"
        case .evaluator: "evaluator"
        case .embedding: "embedding"
        case .guardrail: "guardrail"
        case .datasetItem: "dataset_item"
        case .other(let value): value
        }
    }
}

extension Langfuse.LegacyPromptVariableMapping {
    public enum MappingType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legacy
    }
}

extension Langfuse.LegacyPromptVariableMapping {
    public enum LangfuseObject: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trace
        case span
        case generation
        case event
        case agent
        case tool
        case chain
        case retriever
        case evaluator
        case embedding
        case guardrail
        case datasetItem
        case other(String)
    }
}
