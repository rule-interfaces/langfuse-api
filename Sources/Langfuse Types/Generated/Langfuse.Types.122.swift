import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    public enum DecisionModelQuestion: Hashable, Sendable, JSON.Coded {
        indirect case decisionModelChoiceQuestion(Langfuse.DecisionModelQuestion.DecisionModelChoiceQuestion)
        indirect case decisionModelScoreQuestion(Langfuse.DecisionModelQuestion.DecisionModelScoreQuestion)
        indirect case decisionModelBooleanQuestion(Langfuse.DecisionModelQuestion.DecisionModelBooleanQuestion)
        case other(JSON)
    }
}

extension Langfuse.DecisionModelQuestion.DecisionModelChoiceQuestion.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.DecisionModelQuestion.DecisionModelChoiceQuestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case choice
    }
}

extension Langfuse.DecisionModelQuestion.DecisionModelScoreQuestion.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.DecisionModelQuestion.DecisionModelScoreQuestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case score
    }
}

extension Langfuse.DecisionModelQuestion.DecisionModelBooleanQuestion.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.DecisionModelQuestion.DecisionModelBooleanQuestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case boolean
    }
}

extension Langfuse.DecisionModelQuestion {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("choice") { return .decisionModelChoiceQuestion(try Langfuse.DecisionModelQuestion.DecisionModelChoiceQuestion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("score") { return .decisionModelScoreQuestion(try Langfuse.DecisionModelQuestion.DecisionModelScoreQuestion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("boolean") {
                    return .decisionModelBooleanQuestion(try Langfuse.DecisionModelQuestion.DecisionModelBooleanQuestion.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .decisionModelChoiceQuestion(let value): try Langfuse.DecisionModelQuestion.DecisionModelChoiceQuestion.coder.json(value)
                case .decisionModelScoreQuestion(let value): try Langfuse.DecisionModelQuestion.DecisionModelScoreQuestion.coder.json(value)
                case .decisionModelBooleanQuestion(let value): try Langfuse.DecisionModelQuestion.DecisionModelBooleanQuestion.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Langfuse.DecisionModelQuestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionModelChoiceQuestion: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.DecisionModelQuestion.DecisionModelChoiceQuestion.TypeValue
        public var id: String
        @Named("scoreName")
        public var scoreName: String
        public var instructions: Langfuse.DecisionModelEntry
        public var criteria: [Langfuse.DecisionModelChoiceCriterion]

        public init(id: String, scoreName: String, instructions: Langfuse.DecisionModelEntry, criteria: [Langfuse.DecisionModelChoiceCriterion]) {
            self.id = id
            self.scoreName = scoreName
            self.instructions = instructions
            self.criteria = criteria
            self.type = .choice
        }

        private init(
            type: Langfuse.DecisionModelQuestion.DecisionModelChoiceQuestion.TypeValue,
            id: String,
            scoreName: String,
            instructions: Langfuse.DecisionModelEntry,
            criteria: [Langfuse.DecisionModelChoiceCriterion]
        ) {
            self.type = type
            self.id = id
            self.scoreName = scoreName
            self.instructions = instructions
            self.criteria = criteria
        }
    }
}

extension Langfuse.DecisionModelQuestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionModelScoreQuestion: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.DecisionModelQuestion.DecisionModelScoreQuestion.TypeValue
        public var id: String
        @Named("scoreName")
        public var scoreName: String
        public var instructions: Langfuse.DecisionModelEntry
        public var criteria: [Langfuse.DecisionModelScoreCriterion]

        public init(id: String, scoreName: String, instructions: Langfuse.DecisionModelEntry, criteria: [Langfuse.DecisionModelScoreCriterion]) {
            self.id = id
            self.scoreName = scoreName
            self.instructions = instructions
            self.criteria = criteria
            self.type = .score
        }

        private init(
            type: Langfuse.DecisionModelQuestion.DecisionModelScoreQuestion.TypeValue,
            id: String,
            scoreName: String,
            instructions: Langfuse.DecisionModelEntry,
            criteria: [Langfuse.DecisionModelScoreCriterion]
        ) {
            self.type = type
            self.id = id
            self.scoreName = scoreName
            self.instructions = instructions
            self.criteria = criteria
        }
    }
}

extension Langfuse.DecisionModelQuestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionModelBooleanQuestion: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.DecisionModelQuestion.DecisionModelBooleanQuestion.TypeValue
        public var id: String
        @Named("scoreName")
        public var scoreName: String
        public var instructions: Langfuse.DecisionModelEntry
        public var criteria: Langfuse.DecisionModelBooleanCriteria?

        public init(id: String, scoreName: String, instructions: Langfuse.DecisionModelEntry, criteria: Langfuse.DecisionModelBooleanCriteria? = nil) {
            self.id = id
            self.scoreName = scoreName
            self.instructions = instructions
            self.criteria = criteria
            self.type = .boolean
        }

        private init(
            type: Langfuse.DecisionModelQuestion.DecisionModelBooleanQuestion.TypeValue,
            id: String,
            scoreName: String,
            instructions: Langfuse.DecisionModelEntry,
            criteria: Langfuse.DecisionModelBooleanCriteria?
        ) {
            self.type = type
            self.id = id
            self.scoreName = scoreName
            self.instructions = instructions
            self.criteria = criteria
        }
    }
}
