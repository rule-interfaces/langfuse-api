public import JSON

extension Langfuse {
    public enum EvaluationRuleReadFilter: Hashable, Sendable, JSON.Coded {
        indirect case evaluationRuleReadFilterWithKey(Langfuse.EvaluationRuleReadFilterWithKey)
        indirect case evaluationRuleReadFilterBase(Langfuse.EvaluationRuleReadFilterBase)
        case other(JSON)
    }
}

extension Langfuse.EvaluationRuleReadFilter {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Langfuse.has(json, ["key", "type", "column", "operator"]) {
                    return .evaluationRuleReadFilterWithKey(try Langfuse.EvaluationRuleReadFilterWithKey.coder.parse(json: json))
                }
                if json.isObject && Langfuse.has(json, ["type", "column", "operator"]) { return .evaluationRuleReadFilterBase(try Langfuse.EvaluationRuleReadFilterBase.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .evaluationRuleReadFilterWithKey(let value): try Langfuse.EvaluationRuleReadFilterWithKey.coder.json(value)
                case .evaluationRuleReadFilterBase(let value): try Langfuse.EvaluationRuleReadFilterBase.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
