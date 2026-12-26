public import JSON

extension Langfuse {
    public enum SkillVersionFileCreateInput: Hashable, Sendable, JSON.Coded {
        indirect case skillVersionFileInput(Langfuse.SkillVersionFileInput)
        indirect case skillVersionFileReference(Langfuse.SkillVersionFileReference)
        case other(JSON)
    }
}

extension Langfuse.SkillVersionFileCreateInput {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Langfuse.has(json, ["path", "content"]) { return .skillVersionFileInput(try Langfuse.SkillVersionFileInput.coder.parse(json: json)) }
                if json.isObject && Langfuse.has(json, ["path", "sha256Hash"]) { return .skillVersionFileReference(try Langfuse.SkillVersionFileReference.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .skillVersionFileInput(let value): try Langfuse.SkillVersionFileInput.coder.json(value)
                case .skillVersionFileReference(let value): try Langfuse.SkillVersionFileReference.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
