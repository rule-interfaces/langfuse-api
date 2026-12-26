public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    public enum EvaluationRuleFilter: Hashable, Sendable, JSON.Coded {
        indirect case dateTimeEvaluationRuleFilter(Langfuse.EvaluationRuleFilter.DateTimeEvaluationRuleFilter)
        indirect case stringEvaluationRuleFilter(Langfuse.EvaluationRuleFilter.StringEvaluationRuleFilter)
        indirect case numberEvaluationRuleFilter(Langfuse.EvaluationRuleFilter.NumberEvaluationRuleFilter)
        indirect case stringOptionsEvaluationRuleFilter(Langfuse.EvaluationRuleFilter.StringOptionsEvaluationRuleFilter)
        indirect case categoryOptionsEvaluationRuleFilter(Langfuse.EvaluationRuleFilter.CategoryOptionsEvaluationRuleFilter)
        indirect case arrayOptionsEvaluationRuleFilter(Langfuse.EvaluationRuleFilter.ArrayOptionsEvaluationRuleFilter)
        indirect case stringObjectEvaluationRuleFilter(Langfuse.EvaluationRuleFilter.StringObjectEvaluationRuleFilter)
        indirect case numberObjectEvaluationRuleFilter(Langfuse.EvaluationRuleFilter.NumberObjectEvaluationRuleFilter)
        indirect case booleanEvaluationRuleFilter(Langfuse.EvaluationRuleFilter.BooleanEvaluationRuleFilter)
        indirect case nullEvaluationRuleFilter(Langfuse.EvaluationRuleFilter.NullEvaluationRuleFilter)
        case other(JSON)
    }
}

extension Langfuse.EvaluationRuleFilter.DateTimeEvaluationRuleFilter.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.EvaluationRuleFilter.DateTimeEvaluationRuleFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datetime
    }
}

extension Langfuse.EvaluationRuleFilter.StringEvaluationRuleFilter.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.EvaluationRuleFilter.StringEvaluationRuleFilter.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "=": .empty
            case "contains": .contains
            case "does not contain": .doesNotContain
            case "starts with": .startsWith
            case "ends with": .endsWith
            case "is not empty": .isNotEmpty
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .empty: "="
        case .contains: "contains"
        case .doesNotContain: "does not contain"
        case .startsWith: "starts with"
        case .endsWith: "ends with"
        case .isNotEmpty: "is not empty"
        case .other(let value): value
        }
    }
}

extension Langfuse.EvaluationRuleFilter.StringEvaluationRuleFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension Langfuse.EvaluationRuleFilter.StringEvaluationRuleFilter {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case empty
        case contains
        case doesNotContain
        case startsWith
        case endsWith
        case isNotEmpty
        case other(String)
    }
}

extension Langfuse.EvaluationRuleFilter.NumberEvaluationRuleFilter.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.EvaluationRuleFilter.NumberEvaluationRuleFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case number
    }
}

extension Langfuse.EvaluationRuleFilter.StringOptionsEvaluationRuleFilter.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.EvaluationRuleFilter.StringOptionsEvaluationRuleFilter.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "any of": .anyOf
            case "none of": .noneOf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anyOf: "any of"
        case .noneOf: "none of"
        case .other(let value): value
        }
    }
}

extension Langfuse.EvaluationRuleFilter.StringOptionsEvaluationRuleFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stringOptions
    }
}

extension Langfuse.EvaluationRuleFilter.StringOptionsEvaluationRuleFilter {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anyOf
        case noneOf
        case other(String)
    }
}

extension Langfuse.EvaluationRuleFilter.CategoryOptionsEvaluationRuleFilter.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.EvaluationRuleFilter.CategoryOptionsEvaluationRuleFilter.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "any of": .anyOf
            case "none of": .noneOf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anyOf: "any of"
        case .noneOf: "none of"
        case .other(let value): value
        }
    }
}

extension Langfuse.EvaluationRuleFilter.CategoryOptionsEvaluationRuleFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case categoryOptions
    }
}

extension Langfuse.EvaluationRuleFilter.CategoryOptionsEvaluationRuleFilter {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anyOf
        case noneOf
        case other(String)
    }
}

extension Langfuse.EvaluationRuleFilter.ArrayOptionsEvaluationRuleFilter.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.EvaluationRuleFilter.ArrayOptionsEvaluationRuleFilter.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "any of": .anyOf
            case "none of": .noneOf
            case "all of": .allOf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anyOf: "any of"
        case .noneOf: "none of"
        case .allOf: "all of"
        case .other(let value): value
        }
    }
}

extension Langfuse.EvaluationRuleFilter.ArrayOptionsEvaluationRuleFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case arrayOptions
    }
}

extension Langfuse.EvaluationRuleFilter.ArrayOptionsEvaluationRuleFilter {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anyOf
        case noneOf
        case allOf
        case other(String)
    }
}

extension Langfuse.EvaluationRuleFilter.StringObjectEvaluationRuleFilter.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.EvaluationRuleFilter.StringObjectEvaluationRuleFilter.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "=": .empty
            case "contains": .contains
            case "does not contain": .doesNotContain
            case "starts with": .startsWith
            case "ends with": .endsWith
            case "is set": .isSet
            case "is not set": .isNotSet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .empty: "="
        case .contains: "contains"
        case .doesNotContain: "does not contain"
        case .startsWith: "starts with"
        case .endsWith: "ends with"
        case .isSet: "is set"
        case .isNotSet: "is not set"
        case .other(let value): value
        }
    }
}

extension Langfuse.EvaluationRuleFilter.StringObjectEvaluationRuleFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stringObject
    }
}

extension Langfuse.EvaluationRuleFilter.StringObjectEvaluationRuleFilter {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case empty
        case contains
        case doesNotContain
        case startsWith
        case endsWith
        case isSet
        case isNotSet
        case other(String)
    }
}

extension Langfuse.EvaluationRuleFilter.NumberObjectEvaluationRuleFilter.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.EvaluationRuleFilter.NumberObjectEvaluationRuleFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case numberObject
    }
}

extension Langfuse.EvaluationRuleFilter.BooleanEvaluationRuleFilter.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.EvaluationRuleFilter.BooleanEvaluationRuleFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case boolean
    }
}

extension Langfuse.EvaluationRuleFilter.NullEvaluationRuleFilter.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.EvaluationRuleFilter.NullEvaluationRuleFilter.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is null": .isNull
            case "is not null": .isNotNull
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .isNull: "is null"
        case .isNotNull: "is not null"
        case .other(let value): value
        }
    }
}

extension Langfuse.EvaluationRuleFilter.NullEvaluationRuleFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case null
    }
}

extension Langfuse.EvaluationRuleFilter.NullEvaluationRuleFilter {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case isNull
        case isNotNull
        case other(String)
    }
}

extension Langfuse.EvaluationRuleFilter {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("categoryOptions") {
                    return .categoryOptionsEvaluationRuleFilter(try Langfuse.EvaluationRuleFilter.CategoryOptionsEvaluationRuleFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("stringObject") {
                    return .stringObjectEvaluationRuleFilter(try Langfuse.EvaluationRuleFilter.StringObjectEvaluationRuleFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("numberObject") {
                    return .numberObjectEvaluationRuleFilter(try Langfuse.EvaluationRuleFilter.NumberObjectEvaluationRuleFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("datetime") {
                    return .dateTimeEvaluationRuleFilter(try Langfuse.EvaluationRuleFilter.DateTimeEvaluationRuleFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") { return .stringEvaluationRuleFilter(try Langfuse.EvaluationRuleFilter.StringEvaluationRuleFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("number") { return .numberEvaluationRuleFilter(try Langfuse.EvaluationRuleFilter.NumberEvaluationRuleFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("stringOptions") {
                    return .stringOptionsEvaluationRuleFilter(try Langfuse.EvaluationRuleFilter.StringOptionsEvaluationRuleFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("arrayOptions") {
                    return .arrayOptionsEvaluationRuleFilter(try Langfuse.EvaluationRuleFilter.ArrayOptionsEvaluationRuleFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("boolean") { return .booleanEvaluationRuleFilter(try Langfuse.EvaluationRuleFilter.BooleanEvaluationRuleFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("null") { return .nullEvaluationRuleFilter(try Langfuse.EvaluationRuleFilter.NullEvaluationRuleFilter.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dateTimeEvaluationRuleFilter(let value): try Langfuse.EvaluationRuleFilter.DateTimeEvaluationRuleFilter.coder.json(value)
                case .stringEvaluationRuleFilter(let value): try Langfuse.EvaluationRuleFilter.StringEvaluationRuleFilter.coder.json(value)
                case .numberEvaluationRuleFilter(let value): try Langfuse.EvaluationRuleFilter.NumberEvaluationRuleFilter.coder.json(value)
                case .stringOptionsEvaluationRuleFilter(let value): try Langfuse.EvaluationRuleFilter.StringOptionsEvaluationRuleFilter.coder.json(value)
                case .categoryOptionsEvaluationRuleFilter(let value): try Langfuse.EvaluationRuleFilter.CategoryOptionsEvaluationRuleFilter.coder.json(value)
                case .arrayOptionsEvaluationRuleFilter(let value): try Langfuse.EvaluationRuleFilter.ArrayOptionsEvaluationRuleFilter.coder.json(value)
                case .stringObjectEvaluationRuleFilter(let value): try Langfuse.EvaluationRuleFilter.StringObjectEvaluationRuleFilter.coder.json(value)
                case .numberObjectEvaluationRuleFilter(let value): try Langfuse.EvaluationRuleFilter.NumberObjectEvaluationRuleFilter.coder.json(value)
                case .booleanEvaluationRuleFilter(let value): try Langfuse.EvaluationRuleFilter.BooleanEvaluationRuleFilter.coder.json(value)
                case .nullEvaluationRuleFilter(let value): try Langfuse.EvaluationRuleFilter.NullEvaluationRuleFilter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Langfuse.EvaluationRuleFilter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateTimeEvaluationRuleFilter: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.EvaluationRuleFilter.DateTimeEvaluationRuleFilter.TypeValue
        public var column: String
        public var `operator`: String
        public var value: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(column: String, operator: String, value: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.column = column
            self.`operator` = `operator`
            self.value = value
            self.type = .datetime
        }

        private init(type: Langfuse.EvaluationRuleFilter.DateTimeEvaluationRuleFilter.TypeValue, column: String, operator: String, value: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.type = type
            self.column = column
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension Langfuse.EvaluationRuleFilter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StringEvaluationRuleFilter: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.EvaluationRuleFilter.StringEvaluationRuleFilter.TypeValue
        public var column: String
        public var `operator`: Langfuse.EvaluationRuleFilter.StringEvaluationRuleFilter.Operator
        public var value: String

        public init(column: String, operator: Langfuse.EvaluationRuleFilter.StringEvaluationRuleFilter.Operator, value: String) {
            self.column = column
            self.`operator` = `operator`
            self.value = value
            self.type = .string
        }

        private init(
            type: Langfuse.EvaluationRuleFilter.StringEvaluationRuleFilter.TypeValue,
            column: String,
            operator: Langfuse.EvaluationRuleFilter.StringEvaluationRuleFilter.Operator,
            value: String
        ) {
            self.type = type
            self.column = column
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension Langfuse.EvaluationRuleFilter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumberEvaluationRuleFilter: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.EvaluationRuleFilter.NumberEvaluationRuleFilter.TypeValue
        public var column: String
        public var `operator`: String
        public var value: Double

        public init(column: String, operator: String, value: Double) {
            self.column = column
            self.`operator` = `operator`
            self.value = value
            self.type = .number
        }

        private init(type: Langfuse.EvaluationRuleFilter.NumberEvaluationRuleFilter.TypeValue, column: String, operator: String, value: Double) {
            self.type = type
            self.column = column
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension Langfuse.EvaluationRuleFilter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StringOptionsEvaluationRuleFilter: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.EvaluationRuleFilter.StringOptionsEvaluationRuleFilter.TypeValue
        public var column: String
        public var `operator`: Langfuse.EvaluationRuleFilter.StringOptionsEvaluationRuleFilter.Operator
        public var value: [String]

        public init(column: String, operator: Langfuse.EvaluationRuleFilter.StringOptionsEvaluationRuleFilter.Operator, value: [String]) {
            self.column = column
            self.`operator` = `operator`
            self.value = value
            self.type = .stringOptions
        }

        private init(
            type: Langfuse.EvaluationRuleFilter.StringOptionsEvaluationRuleFilter.TypeValue,
            column: String,
            operator: Langfuse.EvaluationRuleFilter.StringOptionsEvaluationRuleFilter.Operator,
            value: [String]
        ) {
            self.type = type
            self.column = column
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension Langfuse.EvaluationRuleFilter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CategoryOptionsEvaluationRuleFilter: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.EvaluationRuleFilter.CategoryOptionsEvaluationRuleFilter.TypeValue
        public var column: String
        public var key: String
        public var `operator`: Langfuse.EvaluationRuleFilter.CategoryOptionsEvaluationRuleFilter.Operator
        public var value: [String]

        public init(column: String, key: String, operator: Langfuse.EvaluationRuleFilter.CategoryOptionsEvaluationRuleFilter.Operator, value: [String]) {
            self.column = column
            self.key = key
            self.`operator` = `operator`
            self.value = value
            self.type = .categoryOptions
        }

        private init(
            type: Langfuse.EvaluationRuleFilter.CategoryOptionsEvaluationRuleFilter.TypeValue,
            column: String,
            key: String,
            operator: Langfuse.EvaluationRuleFilter.CategoryOptionsEvaluationRuleFilter.Operator,
            value: [String]
        ) {
            self.type = type
            self.column = column
            self.key = key
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension Langfuse.EvaluationRuleFilter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArrayOptionsEvaluationRuleFilter: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.EvaluationRuleFilter.ArrayOptionsEvaluationRuleFilter.TypeValue
        public var column: String
        public var `operator`: Langfuse.EvaluationRuleFilter.ArrayOptionsEvaluationRuleFilter.Operator
        public var value: [String]

        public init(column: String, operator: Langfuse.EvaluationRuleFilter.ArrayOptionsEvaluationRuleFilter.Operator, value: [String]) {
            self.column = column
            self.`operator` = `operator`
            self.value = value
            self.type = .arrayOptions
        }

        private init(
            type: Langfuse.EvaluationRuleFilter.ArrayOptionsEvaluationRuleFilter.TypeValue,
            column: String,
            operator: Langfuse.EvaluationRuleFilter.ArrayOptionsEvaluationRuleFilter.Operator,
            value: [String]
        ) {
            self.type = type
            self.column = column
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension Langfuse.EvaluationRuleFilter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StringObjectEvaluationRuleFilter: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.EvaluationRuleFilter.StringObjectEvaluationRuleFilter.TypeValue
        public var column: String
        public var key: String
        public var `operator`: Langfuse.EvaluationRuleFilter.StringObjectEvaluationRuleFilter.Operator
        public var value: String

        public init(column: String, key: String, operator: Langfuse.EvaluationRuleFilter.StringObjectEvaluationRuleFilter.Operator, value: String) {
            self.column = column
            self.key = key
            self.`operator` = `operator`
            self.value = value
            self.type = .stringObject
        }

        private init(
            type: Langfuse.EvaluationRuleFilter.StringObjectEvaluationRuleFilter.TypeValue,
            column: String,
            key: String,
            operator: Langfuse.EvaluationRuleFilter.StringObjectEvaluationRuleFilter.Operator,
            value: String
        ) {
            self.type = type
            self.column = column
            self.key = key
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension Langfuse.EvaluationRuleFilter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumberObjectEvaluationRuleFilter: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.EvaluationRuleFilter.NumberObjectEvaluationRuleFilter.TypeValue
        public var column: String
        public var key: String
        public var `operator`: String
        public var value: Double

        public init(column: String, key: String, operator: String, value: Double) {
            self.column = column
            self.key = key
            self.`operator` = `operator`
            self.value = value
            self.type = .numberObject
        }

        private init(type: Langfuse.EvaluationRuleFilter.NumberObjectEvaluationRuleFilter.TypeValue, column: String, key: String, operator: String, value: Double) {
            self.type = type
            self.column = column
            self.key = key
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension Langfuse.EvaluationRuleFilter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BooleanEvaluationRuleFilter: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.EvaluationRuleFilter.BooleanEvaluationRuleFilter.TypeValue
        public var column: String
        public var `operator`: String
        public var value: Bool

        public init(column: String, operator: String, value: Bool) {
            self.column = column
            self.`operator` = `operator`
            self.value = value
            self.type = .boolean
        }

        private init(type: Langfuse.EvaluationRuleFilter.BooleanEvaluationRuleFilter.TypeValue, column: String, operator: String, value: Bool) {
            self.type = type
            self.column = column
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension Langfuse.EvaluationRuleFilter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NullEvaluationRuleFilter: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.EvaluationRuleFilter.NullEvaluationRuleFilter.TypeValue
        public var column: String
        public var `operator`: Langfuse.EvaluationRuleFilter.NullEvaluationRuleFilter.Operator
        public var value: String

        public init(column: String, operator: Langfuse.EvaluationRuleFilter.NullEvaluationRuleFilter.Operator, value: String) {
            self.column = column
            self.`operator` = `operator`
            self.value = value
            self.type = .null
        }

        private init(type: Langfuse.EvaluationRuleFilter.NullEvaluationRuleFilter.TypeValue, column: String, operator: Langfuse.EvaluationRuleFilter.NullEvaluationRuleFilter.Operator, value: String) {
            self.type = type
            self.column = column
            self.`operator` = `operator`
            self.value = value
        }
    }
}
