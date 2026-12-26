import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Langfuse_Types

extension LangfuseContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EvaluationRules: EvaluationRules.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangfuseContracts.API.V2.EvaluationRules.Request.ListQuery) async throws(Langfuse.Failure) -> Langfuse.EvaluationRulesPage
            func create(_ request: LangfuseContracts.API.V2.EvaluationRules.Request.Create) async throws(Langfuse.Failure) -> Langfuse.EvaluationRule
            func get(evaluationRuleId: String) async throws(Langfuse.Failure) -> Langfuse.EvaluationRule
            func update(evaluationRuleId: String, _ request: LangfuseContracts.API.V2.EvaluationRules.Request.Update) async throws(Langfuse.Failure) -> Langfuse.EvaluationRule
            func delete(evaluationRuleId: String) async throws(Langfuse.Failure) -> Langfuse.DeletedEvaluationRule
        }
    }
}

extension LangfuseContracts.API.V2.EvaluationRules: HTTP.Interface {}

extension LangfuseContracts.API.V2.EvaluationRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/v2/evaluation-rules"
        HTTP.Query.form(LangfuseContracts.API.V2.EvaluationRules.Request.ListQuery.self)
    }
}

extension LangfuseContracts.API.V2.EvaluationRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/v2/evaluation-rules"
        HTTP.Body.json(LangfuseContracts.API.V2.EvaluationRules.Request.Create.self)
    }
}

extension LangfuseContracts.API.V2.EvaluationRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/v2/evaluation-rules"
        \.evaluationRuleId
    }
}

extension LangfuseContracts.API.V2.EvaluationRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/public/v2/evaluation-rules"
        \.evaluationRuleId
        HTTP.Body.json(LangfuseContracts.API.V2.EvaluationRules.Request.Update.self)
    }
}

extension LangfuseContracts.API.V2.EvaluationRules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/v2/evaluation-rules"
        \.evaluationRuleId
    }
}

extension LangfuseContracts.API.V2.EvaluationRules {
    public enum Request {}
}

extension LangfuseContracts.API.V2.EvaluationRules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?
        public var target: String?

        public init(limit: Int64? = nil, cursor: String? = nil, target: String? = nil) {
            self.limit = limit
            self.cursor = cursor
            self.target = target
        }
    }
}

extension LangfuseContracts.API.V2.EvaluationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var enabled: Bool
        @Named("evaluatorAssignments")
        public var evaluatorAssignments: [Langfuse.EvaluationRuleEvaluatorAssignmentInput]
        public var target: LangfuseContracts.API.V2.EvaluationRules.Request.Create.Target?
        public var sampling: Double?
        public var filter: [Langfuse.EvaluationRuleFilter]?

        public init(
            name: String,
            enabled: Bool,
            evaluatorAssignments: [Langfuse.EvaluationRuleEvaluatorAssignmentInput],
            target: LangfuseContracts.API.V2.EvaluationRules.Request.Create.Target? = nil,
            sampling: Double? = nil,
            filter: [Langfuse.EvaluationRuleFilter]? = nil
        ) {
            self.name = name
            self.enabled = enabled
            self.evaluatorAssignments = evaluatorAssignments
            self.target = target
            self.sampling = sampling
            self.filter = filter
        }
    }
}

extension LangfuseContracts.API.V2.EvaluationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var enabled: Bool?
        public var sampling: Double?
        public var filter: [Langfuse.EvaluationRuleFilter]?
        @Named("evaluatorAssignments")
        public var evaluatorAssignments: [Langfuse.EvaluationRuleEvaluatorAssignmentInput]?

        public init(
            name: String? = nil,
            enabled: Bool? = nil,
            sampling: Double? = nil,
            filter: [Langfuse.EvaluationRuleFilter]? = nil,
            evaluatorAssignments: [Langfuse.EvaluationRuleEvaluatorAssignmentInput]? = nil
        ) {
            self.name = name
            self.enabled = enabled
            self.sampling = sampling
            self.filter = filter
            self.evaluatorAssignments = evaluatorAssignments
        }
    }
}

extension LangfuseContracts.API.V2.EvaluationRules.Request.Create.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "observation": .observation
            case "trace": .trace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .observation: "observation"
        case .trace: "trace"
        case .other(let value): value
        }
    }
}

extension LangfuseContracts.API.V2.EvaluationRules.Request.Create {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case observation
        case trace
        case other(String)
    }
}
