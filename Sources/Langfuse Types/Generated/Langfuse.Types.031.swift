public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    public enum Evaluator: Hashable, Sendable, JSON.Coded {
        indirect case llmAsJudgeEvaluator(Langfuse.Evaluator.LlmAsJudgeEvaluator)
        indirect case codeEvaluator(Langfuse.Evaluator.CodeEvaluator)
        indirect case decisionModelEvaluator(Langfuse.Evaluator.DecisionModelEvaluator)
        case other(JSON)
    }
}

extension Langfuse.Evaluator.LlmAsJudgeEvaluator.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.Evaluator.LlmAsJudgeEvaluator.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension Langfuse.Evaluator.LlmAsJudgeEvaluator {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case llmAsJudge = "llm_as_judge"
    }
}

extension Langfuse.Evaluator.LlmAsJudgeEvaluator {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case other(String)
    }
}

extension Langfuse.Evaluator.CodeEvaluator.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.Evaluator.CodeEvaluator.SourceCodeLanguage {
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

extension Langfuse.Evaluator.CodeEvaluator.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension Langfuse.Evaluator.CodeEvaluator {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case code
    }
}

extension Langfuse.Evaluator.CodeEvaluator {
    public enum SourceCodeLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case python
        case typescript
        case other(String)
    }
}

extension Langfuse.Evaluator.CodeEvaluator {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case other(String)
    }
}

extension Langfuse.Evaluator.DecisionModelEvaluator.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.Evaluator.DecisionModelEvaluator.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension Langfuse.Evaluator.DecisionModelEvaluator {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case decisionModel = "decision_model"
    }
}

extension Langfuse.Evaluator.DecisionModelEvaluator {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case other(String)
    }
}

extension Langfuse.Evaluator {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("llm_as_judge") { return .llmAsJudgeEvaluator(try Langfuse.Evaluator.LlmAsJudgeEvaluator.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("decision_model") { return .decisionModelEvaluator(try Langfuse.Evaluator.DecisionModelEvaluator.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code") { return .codeEvaluator(try Langfuse.Evaluator.CodeEvaluator.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .llmAsJudgeEvaluator(let value): try Langfuse.Evaluator.LlmAsJudgeEvaluator.coder.json(value)
                case .codeEvaluator(let value): try Langfuse.Evaluator.CodeEvaluator.coder.json(value)
                case .decisionModelEvaluator(let value): try Langfuse.Evaluator.DecisionModelEvaluator.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Langfuse.Evaluator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LlmAsJudgeEvaluator: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.Evaluator.LlmAsJudgeEvaluator.TypeValue
        public var prompt: [Langfuse.EvaluatorChatMessage]
        public var variables: [String]
        @Named("modelConfig")
        public var modelConfig: Langfuse.EvaluatorModelConfig
        @Named("outputDefinition")
        public var outputDefinition: Langfuse.PublicEvaluatorOutputDefinition
        public var id: String
        public var name: String
        @Named("createdBy")
        public var createdBy: Langfuse.Creator
        public var status: Langfuse.Evaluator.LlmAsJudgeEvaluator.Status
        @Named("evaluationRuleAssignments")
        public var evaluationRuleAssignments: [Langfuse.EvaluationRuleAssignment]
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("versionId")
        public var versionId: String
        public var version: Int64
        @Named("versionCreatedAt")
        public var versionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("versionCreatedBy")
        public var versionCreatedBy: Langfuse.Creator
        @Named("variableMapping")
        public var variableMapping: [Langfuse.PromptVariableMappingRead]?
        public var description: String?
        @Named("pausedAt")
        public var pausedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("pausedReason")
        public var pausedReason: String?
        @Named("pausedMessage")
        public var pausedMessage: String?

        public init(
            prompt: [Langfuse.EvaluatorChatMessage],
            variables: [String],
            modelConfig: Langfuse.EvaluatorModelConfig,
            outputDefinition: Langfuse.PublicEvaluatorOutputDefinition,
            id: String,
            name: String,
            createdBy: Langfuse.Creator,
            status: Langfuse.Evaluator.LlmAsJudgeEvaluator.Status,
            evaluationRuleAssignments: [Langfuse.EvaluationRuleAssignment],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            versionId: String,
            version: Int64,
            versionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            versionCreatedBy: Langfuse.Creator,
            variableMapping: [Langfuse.PromptVariableMappingRead]? = nil,
            description: String? = nil,
            pausedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pausedReason: String? = nil,
            pausedMessage: String? = nil
        ) {
            self.prompt = prompt
            self.variables = variables
            self.modelConfig = modelConfig
            self.outputDefinition = outputDefinition
            self.id = id
            self.name = name
            self.createdBy = createdBy
            self.status = status
            self.evaluationRuleAssignments = evaluationRuleAssignments
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.versionId = versionId
            self.version = version
            self.versionCreatedAt = versionCreatedAt
            self.versionCreatedBy = versionCreatedBy
            self.variableMapping = variableMapping
            self.description = description
            self.pausedAt = pausedAt
            self.pausedReason = pausedReason
            self.pausedMessage = pausedMessage
            self.type = .llmAsJudge
        }

        private init(
            type: Langfuse.Evaluator.LlmAsJudgeEvaluator.TypeValue,
            prompt: [Langfuse.EvaluatorChatMessage],
            variables: [String],
            modelConfig: Langfuse.EvaluatorModelConfig,
            outputDefinition: Langfuse.PublicEvaluatorOutputDefinition,
            id: String,
            name: String,
            createdBy: Langfuse.Creator,
            status: Langfuse.Evaluator.LlmAsJudgeEvaluator.Status,
            evaluationRuleAssignments: [Langfuse.EvaluationRuleAssignment],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            versionId: String,
            version: Int64,
            versionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            versionCreatedBy: Langfuse.Creator,
            variableMapping: [Langfuse.PromptVariableMappingRead]?,
            description: String?,
            pausedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            pausedReason: String?,
            pausedMessage: String?
        ) {
            self.type = type
            self.prompt = prompt
            self.variables = variables
            self.modelConfig = modelConfig
            self.outputDefinition = outputDefinition
            self.id = id
            self.name = name
            self.createdBy = createdBy
            self.status = status
            self.evaluationRuleAssignments = evaluationRuleAssignments
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.versionId = versionId
            self.version = version
            self.versionCreatedAt = versionCreatedAt
            self.versionCreatedBy = versionCreatedBy
            self.variableMapping = variableMapping
            self.description = description
            self.pausedAt = pausedAt
            self.pausedReason = pausedReason
            self.pausedMessage = pausedMessage
        }
    }
}

extension Langfuse.Evaluator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeEvaluator: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.Evaluator.CodeEvaluator.TypeValue
        @Named("sourceCode")
        public var sourceCode: String
        @Named("sourceCodeLanguage")
        public var sourceCodeLanguage: Langfuse.Evaluator.CodeEvaluator.SourceCodeLanguage
        public var id: String
        public var name: String
        @Named("createdBy")
        public var createdBy: Langfuse.Creator
        public var status: Langfuse.Evaluator.CodeEvaluator.Status
        @Named("evaluationRuleAssignments")
        public var evaluationRuleAssignments: [Langfuse.EvaluationRuleAssignment]
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("versionId")
        public var versionId: String
        public var version: Int64
        @Named("versionCreatedAt")
        public var versionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("versionCreatedBy")
        public var versionCreatedBy: Langfuse.Creator
        public var description: String?
        @Named("pausedAt")
        public var pausedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("pausedReason")
        public var pausedReason: String?
        @Named("pausedMessage")
        public var pausedMessage: String?

        public init(
            sourceCode: String,
            sourceCodeLanguage: Langfuse.Evaluator.CodeEvaluator.SourceCodeLanguage,
            id: String,
            name: String,
            createdBy: Langfuse.Creator,
            status: Langfuse.Evaluator.CodeEvaluator.Status,
            evaluationRuleAssignments: [Langfuse.EvaluationRuleAssignment],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            versionId: String,
            version: Int64,
            versionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            versionCreatedBy: Langfuse.Creator,
            description: String? = nil,
            pausedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pausedReason: String? = nil,
            pausedMessage: String? = nil
        ) {
            self.sourceCode = sourceCode
            self.sourceCodeLanguage = sourceCodeLanguage
            self.id = id
            self.name = name
            self.createdBy = createdBy
            self.status = status
            self.evaluationRuleAssignments = evaluationRuleAssignments
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.versionId = versionId
            self.version = version
            self.versionCreatedAt = versionCreatedAt
            self.versionCreatedBy = versionCreatedBy
            self.description = description
            self.pausedAt = pausedAt
            self.pausedReason = pausedReason
            self.pausedMessage = pausedMessage
            self.type = .code
        }

        private init(
            type: Langfuse.Evaluator.CodeEvaluator.TypeValue,
            sourceCode: String,
            sourceCodeLanguage: Langfuse.Evaluator.CodeEvaluator.SourceCodeLanguage,
            id: String,
            name: String,
            createdBy: Langfuse.Creator,
            status: Langfuse.Evaluator.CodeEvaluator.Status,
            evaluationRuleAssignments: [Langfuse.EvaluationRuleAssignment],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            versionId: String,
            version: Int64,
            versionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            versionCreatedBy: Langfuse.Creator,
            description: String?,
            pausedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            pausedReason: String?,
            pausedMessage: String?
        ) {
            self.type = type
            self.sourceCode = sourceCode
            self.sourceCodeLanguage = sourceCodeLanguage
            self.id = id
            self.name = name
            self.createdBy = createdBy
            self.status = status
            self.evaluationRuleAssignments = evaluationRuleAssignments
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.versionId = versionId
            self.version = version
            self.versionCreatedAt = versionCreatedAt
            self.versionCreatedBy = versionCreatedBy
            self.description = description
            self.pausedAt = pausedAt
            self.pausedReason = pausedReason
            self.pausedMessage = pausedMessage
        }
    }
}

extension Langfuse.Evaluator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionModelEvaluator: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.Evaluator.DecisionModelEvaluator.TypeValue
        public var questions: [Langfuse.DecisionModelQuestion]
        public var variables: [String]
        @Named("variableMapping")
        public var variableMapping: [Langfuse.PromptVariableMappingRead]
        @Named("modelConfig")
        public var modelConfig: Langfuse.EvaluatorModelConfig
        public var id: String
        public var name: String
        @Named("createdBy")
        public var createdBy: Langfuse.Creator
        public var status: Langfuse.Evaluator.DecisionModelEvaluator.Status
        @Named("evaluationRuleAssignments")
        public var evaluationRuleAssignments: [Langfuse.EvaluationRuleAssignment]
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("versionId")
        public var versionId: String
        public var version: Int64
        @Named("versionCreatedAt")
        public var versionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("versionCreatedBy")
        public var versionCreatedBy: Langfuse.Creator
        public var description: String?
        @Named("pausedAt")
        public var pausedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("pausedReason")
        public var pausedReason: String?
        @Named("pausedMessage")
        public var pausedMessage: String?

        public init(
            questions: [Langfuse.DecisionModelQuestion],
            variables: [String],
            variableMapping: [Langfuse.PromptVariableMappingRead],
            modelConfig: Langfuse.EvaluatorModelConfig,
            id: String,
            name: String,
            createdBy: Langfuse.Creator,
            status: Langfuse.Evaluator.DecisionModelEvaluator.Status,
            evaluationRuleAssignments: [Langfuse.EvaluationRuleAssignment],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            versionId: String,
            version: Int64,
            versionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            versionCreatedBy: Langfuse.Creator,
            description: String? = nil,
            pausedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pausedReason: String? = nil,
            pausedMessage: String? = nil
        ) {
            self.questions = questions
            self.variables = variables
            self.variableMapping = variableMapping
            self.modelConfig = modelConfig
            self.id = id
            self.name = name
            self.createdBy = createdBy
            self.status = status
            self.evaluationRuleAssignments = evaluationRuleAssignments
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.versionId = versionId
            self.version = version
            self.versionCreatedAt = versionCreatedAt
            self.versionCreatedBy = versionCreatedBy
            self.description = description
            self.pausedAt = pausedAt
            self.pausedReason = pausedReason
            self.pausedMessage = pausedMessage
            self.type = .decisionModel
        }

        private init(
            type: Langfuse.Evaluator.DecisionModelEvaluator.TypeValue,
            questions: [Langfuse.DecisionModelQuestion],
            variables: [String],
            variableMapping: [Langfuse.PromptVariableMappingRead],
            modelConfig: Langfuse.EvaluatorModelConfig,
            id: String,
            name: String,
            createdBy: Langfuse.Creator,
            status: Langfuse.Evaluator.DecisionModelEvaluator.Status,
            evaluationRuleAssignments: [Langfuse.EvaluationRuleAssignment],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            versionId: String,
            version: Int64,
            versionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            versionCreatedBy: Langfuse.Creator,
            description: String?,
            pausedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            pausedReason: String?,
            pausedMessage: String?
        ) {
            self.type = type
            self.questions = questions
            self.variables = variables
            self.variableMapping = variableMapping
            self.modelConfig = modelConfig
            self.id = id
            self.name = name
            self.createdBy = createdBy
            self.status = status
            self.evaluationRuleAssignments = evaluationRuleAssignments
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.versionId = versionId
            self.version = version
            self.versionCreatedAt = versionCreatedAt
            self.versionCreatedBy = versionCreatedBy
            self.description = description
            self.pausedAt = pausedAt
            self.pausedReason = pausedReason
            self.pausedMessage = pausedMessage
        }
    }
}
