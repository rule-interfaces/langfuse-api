public import JSON

extension Langfuse {
    public enum UpdateEvaluatorRequest: Hashable, Sendable, JSON.Coded {
        indirect case updateEvaluatorMetadataRequest(Langfuse.UpdateEvaluatorMetadataRequest)
        indirect case updateLlmAsJudgeEvaluatorRequest(Langfuse.UpdateLlmAsJudgeEvaluatorRequest)
        indirect case updateCodeEvaluatorRequest(Langfuse.UpdateCodeEvaluatorRequest)
        indirect case updateDecisionModelEvaluatorRequest(Langfuse.UpdateDecisionModelEvaluatorRequest)
        case other(JSON)
    }
}

extension Langfuse.UpdateEvaluatorRequest {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("decision_model") { return .updateDecisionModelEvaluatorRequest(try Langfuse.UpdateDecisionModelEvaluatorRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("llm_as_judge") { return .updateLlmAsJudgeEvaluatorRequest(try Langfuse.UpdateLlmAsJudgeEvaluatorRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code") { return .updateCodeEvaluatorRequest(try Langfuse.UpdateCodeEvaluatorRequest.coder.parse(json: json)) }
                if json.isObject { return .updateEvaluatorMetadataRequest(try Langfuse.UpdateEvaluatorMetadataRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .updateEvaluatorMetadataRequest(let value): try Langfuse.UpdateEvaluatorMetadataRequest.coder.json(value)
                case .updateLlmAsJudgeEvaluatorRequest(let value): try Langfuse.UpdateLlmAsJudgeEvaluatorRequest.coder.json(value)
                case .updateCodeEvaluatorRequest(let value): try Langfuse.UpdateCodeEvaluatorRequest.coder.json(value)
                case .updateDecisionModelEvaluatorRequest(let value): try Langfuse.UpdateDecisionModelEvaluatorRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
