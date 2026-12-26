public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableDashboardWidgetDefaultSort: Hashable, Sendable, JSON.Coded {
        public var column: String
        public var order: Langfuse.UnstableDashboardWidgetDefaultSort.Order

        public init(column: String, order: Langfuse.UnstableDashboardWidgetDefaultSort.Order) {
            self.column = column
            self.order = order
        }
    }
}

extension Langfuse.UnstableDashboardWidgetDefaultSort.Order {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASC": .asc
            case "DESC": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "ASC"
        case .desc: "DESC"
        case .other(let value): value
        }
    }
}

extension Langfuse.UnstableDashboardWidgetDefaultSort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
