import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Langfuse_Types

extension LangfuseContracts.API.V2.Prompts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func update(promptName: String, version: Int64, _ request: LangfuseContracts.API.V2.Prompts.Versions.Request.Update) async throws(Langfuse.Failure) -> Langfuse.Prompt
        }
    }
}

extension LangfuseContracts.API.V2.Prompts.Versions: HTTP.Interface {}

extension LangfuseContracts.API.V2.Prompts.Versions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/public/v2/prompts"
        \.promptName
        "versions"
        \.version
        HTTP.Body.json(LangfuseContracts.API.V2.Prompts.Versions.Request.Update.self)
    }
}

extension LangfuseContracts.API.V2.Prompts.Versions {
    public enum Request {}
}

extension LangfuseContracts.API.V2.Prompts.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("newLabels")
        public var newLabels: [String]?
        @Named("removeLabels")
        public var removeLabels: [String]?

        public init(newLabels: [String]? = nil, removeLabels: [String]? = nil) {
            self.newLabels = newLabels
            self.removeLabels = removeLabels
        }
    }
}
