public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableDashboardMultiQueryOrder: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var direction: Langfuse.UnstableDashboardMultiQueryOrder.Direction

        public init(field: String, direction: Langfuse.UnstableDashboardMultiQueryOrder.Direction) {
            self.field = field
            self.direction = direction
        }
    }
}

extension Langfuse.UnstableDashboardMultiQueryOrder.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Langfuse.UnstableDashboardMultiQueryOrder {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
