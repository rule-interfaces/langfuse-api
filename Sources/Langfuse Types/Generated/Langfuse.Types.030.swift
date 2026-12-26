import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    public enum CreateEvaluatorRequest: Hashable, Sendable, JSON.Coded {
        indirect case createLlmAsJudgeEvaluatorRequest(Langfuse.CreateEvaluatorRequest.CreateLlmAsJudgeEvaluatorRequest)
        indirect case createCodeEvaluatorRequest(Langfuse.CreateEvaluatorRequest.CreateCodeEvaluatorRequest)
        indirect case createDecisionModelEvaluatorRequest(Langfuse.CreateEvaluatorRequest.CreateDecisionModelEvaluatorRequest)
        case other(JSON)
    }
}

extension Langfuse.CreateEvaluatorRequest.CreateLlmAsJudgeEvaluatorRequest.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.CreateEvaluatorRequest.CreateLlmAsJudgeEvaluatorRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case llmAsJudge = "llm_as_judge"
    }
}

extension Langfuse.CreateEvaluatorRequest.CreateCodeEvaluatorRequest.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.CreateEvaluatorRequest.CreateCodeEvaluatorRequest.SourceCodeLanguage {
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

extension Langfuse.CreateEvaluatorRequest.CreateCodeEvaluatorRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case code
    }
}

extension Langfuse.CreateEvaluatorRequest.CreateCodeEvaluatorRequest {
    public enum SourceCodeLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case python
        case typescript
        case other(String)
    }
}

extension Langfuse.CreateEvaluatorRequest.CreateDecisionModelEvaluatorRequest.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.CreateEvaluatorRequest.CreateDecisionModelEvaluatorRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case decisionModel = "decision_model"
    }
}

extension Langfuse.CreateEvaluatorRequest {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("decision_model") {
                    return .createDecisionModelEvaluatorRequest(try Langfuse.CreateEvaluatorRequest.CreateDecisionModelEvaluatorRequest.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("llm_as_judge") {
                    return .createLlmAsJudgeEvaluatorRequest(try Langfuse.CreateEvaluatorRequest.CreateLlmAsJudgeEvaluatorRequest.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("code") { return .createCodeEvaluatorRequest(try Langfuse.CreateEvaluatorRequest.CreateCodeEvaluatorRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createLlmAsJudgeEvaluatorRequest(let value): try Langfuse.CreateEvaluatorRequest.CreateLlmAsJudgeEvaluatorRequest.coder.json(value)
                case .createCodeEvaluatorRequest(let value): try Langfuse.CreateEvaluatorRequest.CreateCodeEvaluatorRequest.coder.json(value)
                case .createDecisionModelEvaluatorRequest(let value): try Langfuse.CreateEvaluatorRequest.CreateDecisionModelEvaluatorRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Langfuse.CreateEvaluatorRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateLlmAsJudgeEvaluatorRequest: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.CreateEvaluatorRequest.CreateLlmAsJudgeEvaluatorRequest.TypeValue
        public var name: String
        public var prompt: Langfuse.EvaluatorChatPromptInput
        @Named("outputDefinition")
        public var outputDefinition: Langfuse.EvaluatorOutputDefinition
        public var description: String?
        @Named("modelConfig")
        public var modelConfig: Langfuse.EvaluatorModelConfig?
        @Named("variableMapping")
        public var variableMapping: [Langfuse.PromptVariableMappingInput]?

        public init(
            name: String,
            prompt: Langfuse.EvaluatorChatPromptInput,
            outputDefinition: Langfuse.EvaluatorOutputDefinition,
            description: String? = nil,
            modelConfig: Langfuse.EvaluatorModelConfig? = nil,
            variableMapping: [Langfuse.PromptVariableMappingInput]? = nil
        ) {
            self.name = name
            self.prompt = prompt
            self.outputDefinition = outputDefinition
            self.description = description
            self.modelConfig = modelConfig
            self.variableMapping = variableMapping
            self.type = .llmAsJudge
        }

        private init(
            type: Langfuse.CreateEvaluatorRequest.CreateLlmAsJudgeEvaluatorRequest.TypeValue,
            name: String,
            prompt: Langfuse.EvaluatorChatPromptInput,
            outputDefinition: Langfuse.EvaluatorOutputDefinition,
            description: String?,
            modelConfig: Langfuse.EvaluatorModelConfig?,
            variableMapping: [Langfuse.PromptVariableMappingInput]?
        ) {
            self.type = type
            self.name = name
            self.prompt = prompt
            self.outputDefinition = outputDefinition
            self.description = description
            self.modelConfig = modelConfig
            self.variableMapping = variableMapping
        }
    }
}

extension Langfuse.CreateEvaluatorRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCodeEvaluatorRequest: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.CreateEvaluatorRequest.CreateCodeEvaluatorRequest.TypeValue
        public var name: String
        @Named("sourceCode")
        public var sourceCode: String
        @Named("sourceCodeLanguage")
        public var sourceCodeLanguage: Langfuse.CreateEvaluatorRequest.CreateCodeEvaluatorRequest.SourceCodeLanguage
        public var description: String?

        public init(name: String, sourceCode: String, sourceCodeLanguage: Langfuse.CreateEvaluatorRequest.CreateCodeEvaluatorRequest.SourceCodeLanguage, description: String? = nil) {
            self.name = name
            self.sourceCode = sourceCode
            self.sourceCodeLanguage = sourceCodeLanguage
            self.description = description
            self.type = .code
        }

        private init(
            type: Langfuse.CreateEvaluatorRequest.CreateCodeEvaluatorRequest.TypeValue,
            name: String,
            sourceCode: String,
            sourceCodeLanguage: Langfuse.CreateEvaluatorRequest.CreateCodeEvaluatorRequest.SourceCodeLanguage,
            description: String?
        ) {
            self.type = type
            self.name = name
            self.sourceCode = sourceCode
            self.sourceCodeLanguage = sourceCodeLanguage
            self.description = description
        }
    }
}

extension Langfuse.CreateEvaluatorRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDecisionModelEvaluatorRequest: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.CreateEvaluatorRequest.CreateDecisionModelEvaluatorRequest.TypeValue
        public var name: String
        public var questions: [Langfuse.DecisionModelQuestion]
        @Named("modelConfig")
        public var modelConfig: Langfuse.EvaluatorModelConfig
        @Named("variableMapping")
        public var variableMapping: [Langfuse.PromptVariableMappingInput]
        public var description: String?

        public init(
            name: String,
            questions: [Langfuse.DecisionModelQuestion],
            modelConfig: Langfuse.EvaluatorModelConfig,
            variableMapping: [Langfuse.PromptVariableMappingInput],
            description: String? = nil
        ) {
            self.name = name
            self.questions = questions
            self.modelConfig = modelConfig
            self.variableMapping = variableMapping
            self.description = description
            self.type = .decisionModel
        }

        private init(
            type: Langfuse.CreateEvaluatorRequest.CreateDecisionModelEvaluatorRequest.TypeValue,
            name: String,
            questions: [Langfuse.DecisionModelQuestion],
            modelConfig: Langfuse.EvaluatorModelConfig,
            variableMapping: [Langfuse.PromptVariableMappingInput],
            description: String?
        ) {
            self.type = type
            self.name = name
            self.questions = questions
            self.modelConfig = modelConfig
            self.variableMapping = variableMapping
            self.description = description
        }
    }
}
