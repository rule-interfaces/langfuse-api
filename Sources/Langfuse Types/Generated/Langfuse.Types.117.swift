public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    public enum EvaluatorVersion: Hashable, Sendable, JSON.Coded {
        indirect case llmAsJudgeEvaluatorVersion(Langfuse.EvaluatorVersion.LlmAsJudgeEvaluatorVersion)
        indirect case codeEvaluatorVersion(Langfuse.EvaluatorVersion.CodeEvaluatorVersion)
        indirect case decisionModelEvaluatorVersion(Langfuse.EvaluatorVersion.DecisionModelEvaluatorVersion)
        case other(JSON)
    }
}

extension Langfuse.EvaluatorVersion.LlmAsJudgeEvaluatorVersion.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.EvaluatorVersion.LlmAsJudgeEvaluatorVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case llmAsJudge = "llm_as_judge"
    }
}

extension Langfuse.EvaluatorVersion.CodeEvaluatorVersion.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.EvaluatorVersion.CodeEvaluatorVersion.SourceCodeLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PYTHON": .python
            case "TYPESCRIPT": .typescript
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .python: "PYTHON"
        case .typescript: "TYPESCRIPT"
        case .other(let value): value
        }
    }
}

extension Langfuse.EvaluatorVersion.CodeEvaluatorVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case code
    }
}

extension Langfuse.EvaluatorVersion.CodeEvaluatorVersion {
    public enum SourceCodeLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case python
        case typescript
        case other(String)
    }
}

extension Langfuse.EvaluatorVersion.DecisionModelEvaluatorVersion.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.EvaluatorVersion.DecisionModelEvaluatorVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case decisionModel = "decision_model"
    }
}

extension Langfuse.EvaluatorVersion {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("llm_as_judge") { return .llmAsJudgeEvaluatorVersion(try Langfuse.EvaluatorVersion.LlmAsJudgeEvaluatorVersion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("decision_model") {
                    return .decisionModelEvaluatorVersion(try Langfuse.EvaluatorVersion.DecisionModelEvaluatorVersion.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("code") { return .codeEvaluatorVersion(try Langfuse.EvaluatorVersion.CodeEvaluatorVersion.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .llmAsJudgeEvaluatorVersion(let value): try Langfuse.EvaluatorVersion.LlmAsJudgeEvaluatorVersion.coder.json(value)
                case .codeEvaluatorVersion(let value): try Langfuse.EvaluatorVersion.CodeEvaluatorVersion.coder.json(value)
                case .decisionModelEvaluatorVersion(let value): try Langfuse.EvaluatorVersion.DecisionModelEvaluatorVersion.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Langfuse.EvaluatorVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LlmAsJudgeEvaluatorVersion: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.EvaluatorVersion.LlmAsJudgeEvaluatorVersion.TypeValue
        public var prompt: [Langfuse.EvaluatorChatMessage]
        public var variables: [String]
        @Named("modelConfig")
        public var modelConfig: Langfuse.EvaluatorModelConfig
        @Named("outputDefinition")
        public var outputDefinition: Langfuse.PublicEvaluatorOutputDefinition
        public var id: String
        public var version: Int64
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("createdBy")
        public var createdBy: Langfuse.Creator
        @Named("variableMapping")
        public var variableMapping: [Langfuse.PromptVariableMappingRead]?

        public init(
            prompt: [Langfuse.EvaluatorChatMessage],
            variables: [String],
            modelConfig: Langfuse.EvaluatorModelConfig,
            outputDefinition: Langfuse.PublicEvaluatorOutputDefinition,
            id: String,
            version: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: Langfuse.Creator,
            variableMapping: [Langfuse.PromptVariableMappingRead]? = nil
        ) {
            self.prompt = prompt
            self.variables = variables
            self.modelConfig = modelConfig
            self.outputDefinition = outputDefinition
            self.id = id
            self.version = version
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.variableMapping = variableMapping
            self.type = .llmAsJudge
        }

        private init(
            type: Langfuse.EvaluatorVersion.LlmAsJudgeEvaluatorVersion.TypeValue,
            prompt: [Langfuse.EvaluatorChatMessage],
            variables: [String],
            modelConfig: Langfuse.EvaluatorModelConfig,
            outputDefinition: Langfuse.PublicEvaluatorOutputDefinition,
            id: String,
            version: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: Langfuse.Creator,
            variableMapping: [Langfuse.PromptVariableMappingRead]?
        ) {
            self.type = type
            self.prompt = prompt
            self.variables = variables
            self.modelConfig = modelConfig
            self.outputDefinition = outputDefinition
            self.id = id
            self.version = version
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.variableMapping = variableMapping
        }
    }
}

extension Langfuse.EvaluatorVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeEvaluatorVersion: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.EvaluatorVersion.CodeEvaluatorVersion.TypeValue
        @Named("sourceCode")
        public var sourceCode: String
        @Named("sourceCodeLanguage")
        public var sourceCodeLanguage: Langfuse.EvaluatorVersion.CodeEvaluatorVersion.SourceCodeLanguage
        public var id: String
        public var version: Int64
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("createdBy")
        public var createdBy: Langfuse.Creator

        public init(
            sourceCode: String,
            sourceCodeLanguage: Langfuse.EvaluatorVersion.CodeEvaluatorVersion.SourceCodeLanguage,
            id: String,
            version: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: Langfuse.Creator
        ) {
            self.sourceCode = sourceCode
            self.sourceCodeLanguage = sourceCodeLanguage
            self.id = id
            self.version = version
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.type = .code
        }

        private init(
            type: Langfuse.EvaluatorVersion.CodeEvaluatorVersion.TypeValue,
            sourceCode: String,
            sourceCodeLanguage: Langfuse.EvaluatorVersion.CodeEvaluatorVersion.SourceCodeLanguage,
            id: String,
            version: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: Langfuse.Creator
        ) {
            self.type = type
            self.sourceCode = sourceCode
            self.sourceCodeLanguage = sourceCodeLanguage
            self.id = id
            self.version = version
            self.createdAt = createdAt
            self.createdBy = createdBy
        }
    }
}

extension Langfuse.EvaluatorVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionModelEvaluatorVersion: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.EvaluatorVersion.DecisionModelEvaluatorVersion.TypeValue
        public var questions: [Langfuse.DecisionModelQuestion]
        public var variables: [String]
        @Named("variableMapping")
        public var variableMapping: [Langfuse.PromptVariableMappingRead]
        @Named("modelConfig")
        public var modelConfig: Langfuse.EvaluatorModelConfig
        public var id: String
        public var version: Int64
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("createdBy")
        public var createdBy: Langfuse.Creator

        public init(
            questions: [Langfuse.DecisionModelQuestion],
            variables: [String],
            variableMapping: [Langfuse.PromptVariableMappingRead],
            modelConfig: Langfuse.EvaluatorModelConfig,
            id: String,
            version: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: Langfuse.Creator
        ) {
            self.questions = questions
            self.variables = variables
            self.variableMapping = variableMapping
            self.modelConfig = modelConfig
            self.id = id
            self.version = version
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.type = .decisionModel
        }

        private init(
            type: Langfuse.EvaluatorVersion.DecisionModelEvaluatorVersion.TypeValue,
            questions: [Langfuse.DecisionModelQuestion],
            variables: [String],
            variableMapping: [Langfuse.PromptVariableMappingRead],
            modelConfig: Langfuse.EvaluatorModelConfig,
            id: String,
            version: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: Langfuse.Creator
        ) {
            self.type = type
            self.questions = questions
            self.variables = variables
            self.variableMapping = variableMapping
            self.modelConfig = modelConfig
            self.id = id
            self.version = version
            self.createdAt = createdAt
            self.createdBy = createdBy
        }
    }
}
