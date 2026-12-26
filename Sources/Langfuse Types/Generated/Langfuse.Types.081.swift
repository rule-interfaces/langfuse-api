public import JSON

extension Langfuse {
    public enum UnstableDashboardWidgetRead: Hashable, Sendable, JSON.Coded {
        indirect case unstableDashboardWidget(Langfuse.UnstableDashboardWidget)
        indirect case unstableInvalidDashboardWidget(Langfuse.UnstableInvalidDashboardWidget)
        case other(JSON)
    }
}

extension Langfuse.UnstableDashboardWidgetRead {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["invalid"] == .bool(true) { return .unstableInvalidDashboardWidget(try Langfuse.UnstableInvalidDashboardWidget.coder.parse(json: json)) }
                if json.isObject && Langfuse.has(json, ["view", "chartType", "dimensions", "metrics", "filters", "chartConfig", "id", "createdAt", "updatedAt", "name", "description"]) {
                    return .unstableDashboardWidget(try Langfuse.UnstableDashboardWidget.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unstableDashboardWidget(let value): try Langfuse.UnstableDashboardWidget.coder.json(value)
                case .unstableInvalidDashboardWidget(let value): try Langfuse.UnstableInvalidDashboardWidget.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
