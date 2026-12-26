public import JSON

extension Langfuse {
    public enum PromptVariableMapping: Hashable, Sendable, JSON.Coded {
        indirect case promptVariableMappingRead(Langfuse.PromptVariableMappingRead)
        indirect case legacyPromptVariableMapping(Langfuse.LegacyPromptVariableMapping)
        case other(JSON)
    }
}

extension Langfuse.PromptVariableMapping {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mappingType"] == .string("legacy") { return .legacyPromptVariableMapping(try Langfuse.LegacyPromptVariableMapping.coder.parse(json: json)) }
                if json.isObject && Langfuse.has(json, ["variable"]) { return .promptVariableMappingRead(try Langfuse.PromptVariableMappingRead.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .promptVariableMappingRead(let value): try Langfuse.PromptVariableMappingRead.coder.json(value)
                case .legacyPromptVariableMapping(let value): try Langfuse.LegacyPromptVariableMapping.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
