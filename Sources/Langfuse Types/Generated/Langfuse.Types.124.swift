import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    public enum PublicEvaluatorOutputDefinition: Hashable, Sendable, JSON.Coded {
        indirect case publicEvaluatorNumericScore(Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorNumericScore)
        indirect case publicEvaluatorBooleanScore(Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorBooleanScore)
        indirect case publicEvaluatorCategoricalScore(Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorCategoricalScore)
        case other(JSON)
    }
}

extension Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorNumericScore.DataType {
    public var description: String { rawValue }
}

extension Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorNumericScore {
    public enum DataType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case numeric = "NUMERIC"
    }
}

extension Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorBooleanScore.DataType {
    public var description: String { rawValue }
}

extension Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorBooleanScore {
    public enum DataType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case boolean = "BOOLEAN"
    }
}

extension Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorCategoricalScore.DataType {
    public var description: String { rawValue }
}

extension Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorCategoricalScore {
    public enum DataType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case categorical = "CATEGORICAL"
    }
}

extension Langfuse.PublicEvaluatorOutputDefinition {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["dataType"] == .string("CATEGORICAL") {
                    return .publicEvaluatorCategoricalScore(try Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorCategoricalScore.coder.parse(json: json))
                }
                if json.isObject && json["dataType"] == .string("NUMERIC") {
                    return .publicEvaluatorNumericScore(try Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorNumericScore.coder.parse(json: json))
                }
                if json.isObject && json["dataType"] == .string("BOOLEAN") {
                    return .publicEvaluatorBooleanScore(try Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorBooleanScore.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .publicEvaluatorNumericScore(let value): try Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorNumericScore.coder.json(value)
                case .publicEvaluatorBooleanScore(let value): try Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorBooleanScore.coder.json(value)
                case .publicEvaluatorCategoricalScore(let value): try Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorCategoricalScore.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Langfuse.PublicEvaluatorOutputDefinition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicEvaluatorNumericScore: Hashable, Sendable, JSON.Coded {
        @Named("dataType")
        public let dataType: Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorNumericScore.DataType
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
            dataType: Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorNumericScore.DataType,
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

extension Langfuse.PublicEvaluatorOutputDefinition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicEvaluatorBooleanScore: Hashable, Sendable, JSON.Coded {
        @Named("dataType")
        public let dataType: Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorBooleanScore.DataType
        @Named("scoreReasoningInstructions")
        public var scoreReasoningInstructions: String?
        @Named("scoreValueInstructions")
        public var scoreValueInstructions: String?

        public init(scoreReasoningInstructions: String? = nil, scoreValueInstructions: String? = nil) {
            self.scoreReasoningInstructions = scoreReasoningInstructions
            self.scoreValueInstructions = scoreValueInstructions
            self.dataType = .boolean
        }

        private init(dataType: Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorBooleanScore.DataType, scoreReasoningInstructions: String?, scoreValueInstructions: String?) {
            self.dataType = dataType
            self.scoreReasoningInstructions = scoreReasoningInstructions
            self.scoreValueInstructions = scoreValueInstructions
        }
    }
}

extension Langfuse.PublicEvaluatorOutputDefinition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicEvaluatorCategoricalScore: Hashable, Sendable, JSON.Coded {
        @Named("dataType")
        public let dataType: Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorCategoricalScore.DataType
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
            dataType: Langfuse.PublicEvaluatorOutputDefinition.PublicEvaluatorCategoricalScore.DataType,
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
