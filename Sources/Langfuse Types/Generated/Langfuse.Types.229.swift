public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableDashboardMultiQueryFormula: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var label: String
        public var expression: String
        public var format: Langfuse.UnstableDashboardMultiQueryFormula.Format
        public var hidden: Bool?

        public init(id: String, label: String, expression: String, format: Langfuse.UnstableDashboardMultiQueryFormula.Format, hidden: Bool? = nil) {
            self.id = id
            self.label = label
            self.expression = expression
            self.format = format
            self.hidden = hidden
        }
    }
}

extension Langfuse.UnstableDashboardMultiQueryFormula.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "number": .number
            case "percent": .percent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .number: "number"
        case .percent: "percent"
        case .other(let value): value
        }
    }
}

extension Langfuse.UnstableDashboardMultiQueryFormula {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case number
        case percent
        case other(String)
    }
}
