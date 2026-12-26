import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Langfuse_Types

extension LangfuseContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Feedback: Feedback.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LangfuseContracts.API.Feedback.Request.Create) async throws(Langfuse.Failure) -> Langfuse.SubmitFeedbackResponse
        }
    }
}

extension LangfuseContracts.API.Feedback: HTTP.Interface {}

extension LangfuseContracts.API.Feedback.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/feedback"
        HTTP.Body.json(LangfuseContracts.API.Feedback.Request.Create.self)
    }
}

extension LangfuseContracts.API.Feedback {
    public enum Request {}
}

extension LangfuseContracts.API.Feedback.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("targetType")
        public var targetType: LangfuseContracts.API.Feedback.Request.Create.TargetType
        public var target: String
        public var feedback: String
        public var goal: String?
        @Named("referenceUrl")
        public var referenceUrl: String?

        public init(targetType: LangfuseContracts.API.Feedback.Request.Create.TargetType, target: String, feedback: String, goal: String? = nil, referenceUrl: String? = nil) {
            self.targetType = targetType
            self.target = target
            self.feedback = feedback
            self.goal = goal
            self.referenceUrl = referenceUrl
        }
    }
}

extension LangfuseContracts.API.Feedback.Request.Create.TargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "skill": .skill
            case "mcp-tool": .mcpTool
            case "cli": .cli
            case "docs": .docs
            case "public-api": .publicApi
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skill: "skill"
        case .mcpTool: "mcp-tool"
        case .cli: "cli"
        case .docs: "docs"
        case .publicApi: "public-api"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension LangfuseContracts.API.Feedback.Request.Create {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skill
        case mcpTool
        case cli
        case docs
        case publicApi
        case other
        case otherValue(String)
    }
}
