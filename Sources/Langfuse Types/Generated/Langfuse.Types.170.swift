public import JSON

extension Langfuse {
    public enum UnstableWidgetDefinition: Hashable, Sendable, JSON.Coded {
        indirect case unstableMultiQueryWidget(Langfuse.UnstableMultiQueryWidget)
        indirect case unstableMarkdownWidget(Langfuse.UnstableMarkdownWidget)
        case other(JSON)
    }
}

extension Langfuse.UnstableWidgetDefinition {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("multiQuery") { return .unstableMultiQueryWidget(try Langfuse.UnstableMultiQueryWidget.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("markdown") { return .unstableMarkdownWidget(try Langfuse.UnstableMarkdownWidget.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unstableMultiQueryWidget(let value): try Langfuse.UnstableMultiQueryWidget.coder.json(value)
                case .unstableMarkdownWidget(let value): try Langfuse.UnstableMarkdownWidget.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
