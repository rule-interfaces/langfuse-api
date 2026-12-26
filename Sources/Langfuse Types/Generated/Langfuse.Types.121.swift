import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    public enum EvaluatorOutputDefinition: Hashable, Sendable, JSON.Coded {
        indirect case publicEvaluatorNumericScore(Langfuse.EvaluatorOutputDefinition.PublicEvaluatorNumericScore)
        indirect case publicEvaluatorBooleanScore(Langfuse.EvaluatorOutputDefinition.PublicEvaluatorBooleanScore)
        indirect case publicEvaluatorCategoricalScore(Langfuse.EvaluatorOutputDefinition.PublicEvaluatorCategoricalScore)
        case other(JSON)
    }
}

extension Langfuse.EvaluatorOutputDefinition.PublicEvaluatorNumericScore.DataType {
    public var description: String { rawValue }
}

extension Langfuse.EvaluatorOutputDefinition.PublicEvaluatorNumericScore {
    public enum DataType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case numeric = "NUMERIC"
    }
}

extension Langfuse.EvaluatorOutputDefinition.PublicEvaluatorBooleanScore.DataType {
    public var description: String { rawValue }
}

extension Langfuse.EvaluatorOutputDefinition.PublicEvaluatorBooleanScore {
    public enum DataType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case boolean = "BOOLEAN"
    }
}

extension Langfuse.EvaluatorOutputDefinition.PublicEvaluatorCategoricalScore.DataType {
    public var description: String { rawValue }
}

extension Langfuse.EvaluatorOutputDefinition.PublicEvaluatorCategoricalScore {
    public enum DataType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case categorical = "CATEGORICAL"
    }
}

extension Langfuse.EvaluatorOutputDefinition {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["dataType"] == .string("CATEGORICAL") {
                    return .publicEvaluatorCategoricalScore(try Langfuse.EvaluatorOutputDefinition.PublicEvaluatorCategoricalScore.coder.parse(json: json))
                }
                if json.isObject && json["dataType"] == .string("NUMERIC") {
                    return .publicEvaluatorNumericScore(try Langfuse.EvaluatorOutputDefinition.PublicEvaluatorNumericScore.coder.parse(json: json))
                }
                if json.isObject && json["dataType"] == .string("BOOLEAN") {
                    return .publicEvaluatorBooleanScore(try Langfuse.EvaluatorOutputDefinition.PublicEvaluatorBooleanScore.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .publicEvaluatorNumericScore(let value): try Langfuse.EvaluatorOutputDefinition.PublicEvaluatorNumericScore.coder.json(value)
                case .publicEvaluatorBooleanScore(let value): try Langfuse.EvaluatorOutputDefinition.PublicEvaluatorBooleanScore.coder.json(value)
                case .publicEvaluatorCategoricalScore(let value): try Langfuse.EvaluatorOutputDefinition.PublicEvaluatorCategoricalScore.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Langfuse.EvaluatorOutputDefinition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicEvaluatorNumericScore: Hashable, Sendable, JSON.Coded {
        @Named("dataType")
        public let dataType: Langfuse.EvaluatorOutputDefinition.PublicEvaluatorNumericScore.DataType
        @Named("minValue")
        public var minValue: Double?
        @Named("maxValue")
        public var maxValue: Double?
        @Named("scoreReasoningInstructions")
        public var scoreReasoningInstructions: String?
        @Named("scoreValueInstructions")
        public var scoreValueInstructions: String?

        public init(minValue: Double? = nil, maxValue: Double? = nil, scoreReasoningInstructions: String? = nil, scoreValueInstructions: String? = nil) {
            self.minValue = minValue
            self.maxValue = maxValue
            self.scoreReasoningInstructions = scoreReasoningInstructions
            self.scoreValueInstructions = scoreValueInstructions
            self.dataType = .numeric
        }

        private init(
            dataType: Langfuse.EvaluatorOutputDefinition.PublicEvaluatorNumericScore.DataType,
            minValue: Double?,
            maxValue: Double?,
            scoreReasoningInstructions: String?,
            scoreValueInstructions: String?
        ) {
            self.dataType = dataType
            self.minValue = minValue
            self.maxValue = maxValue
            self.scoreReasoningInstructions = scoreReasoningInstructions
            self.scoreValueInstructions = scoreValueInstructions
        }
    }
}

extension Langfuse.EvaluatorOutputDefinition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicEvaluatorBooleanScore: Hashable, Sendable, JSON.Coded {
        @Named("dataType")
        public let dataType: Langfuse.EvaluatorOutputDefinition.PublicEvaluatorBooleanScore.DataType
        @Named("scoreReasoningInstructions")
        public var scoreReasoningInstructions: String?
        @Named("scoreValueInstructions")
        public var scoreValueInstructions: String?

        public init(scoreReasoningInstructions: String? = nil, scoreValueInstructions: String? = nil) {
            self.scoreReasoningInstructions = scoreReasoningInstructions
            self.scoreValueInstructions = scoreValueInstructions
            self.dataType = .boolean
        }

        private init(dataType: Langfuse.EvaluatorOutputDefinition.PublicEvaluatorBooleanScore.DataType, scoreReasoningInstructions: String?, scoreValueInstructions: String?) {
            self.dataType = dataType
            self.scoreReasoningInstructions = scoreReasoningInstructions
            self.scoreValueInstructions = scoreValueInstructions
        }
    }
}

extension Langfuse.EvaluatorOutputDefinition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicEvaluatorCategoricalScore: Hashable, Sendable, JSON.Coded {
        @Named("dataType")
        public let dataType: Langfuse.EvaluatorOutputDefinition.PublicEvaluatorCategoricalScore.DataType
        public var categories: [String]
        @Named("shouldAllowMultipleMatches")
        public var shouldAllowMultipleMatches: Bool
        @Named("scoreReasoningInstructions")
        public var scoreReasoningInstructions: String?
        @Named("scoreValueInstructions")
        public var scoreValueInstructions: String?

        public init(categories: [String], shouldAllowMultipleMatches: Bool, scoreReasoningInstructions: String? = nil, scoreValueInstructions: String? = nil) {
            self.categories = categories
            self.shouldAllowMultipleMatches = shouldAllowMultipleMatches
            self.scoreReasoningInstructions = scoreReasoningInstructions
            self.scoreValueInstructions = scoreValueInstructions
            self.dataType = .categorical
        }

        private init(
            dataType: Langfuse.EvaluatorOutputDefinition.PublicEvaluatorCategoricalScore.DataType,
            categories: [String],
            shouldAllowMultipleMatches: Bool,
            scoreReasoningInstructions: String?,
            scoreValueInstructions: String?
        ) {
            self.dataType = dataType
            self.categories = categories
            self.shouldAllowMultipleMatches = shouldAllowMultipleMatches
            self.scoreReasoningInstructions = scoreReasoningInstructions
            self.scoreValueInstructions = scoreValueInstructions
        }
    }
}
