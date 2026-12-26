public import JSON

extension Langfuse {
    public enum CreatePromptRequest: Hashable, Sendable, JSON.Coded {
        indirect case createChatPromptRequest(Langfuse.CreateChatPromptRequest)
        indirect case createTextPromptRequest(Langfuse.CreateTextPromptRequest)
        case other(JSON)
    }
}

extension Langfuse.CreatePromptRequest {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("chat") { return .createChatPromptRequest(try Langfuse.CreateChatPromptRequest.coder.parse(json: json)) }
                if json.isObject && Langfuse.has(json, ["name", "prompt"]) { return .createTextPromptRequest(try Langfuse.CreateTextPromptRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createChatPromptRequest(let value): try Langfuse.CreateChatPromptRequest.coder.json(value)
                case .createTextPromptRequest(let value): try Langfuse.CreateTextPromptRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
