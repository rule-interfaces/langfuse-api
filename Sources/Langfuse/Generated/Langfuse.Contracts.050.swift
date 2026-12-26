public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Langfuse_Types

extension LangfuseContracts.API.Skills {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func update(skillName: String, skillVersion: Int64, _ request: LangfuseContracts.API.Skills.Versions.Request.Update) async throws(Langfuse.Failure) -> Langfuse.SkillVersion
            func delete(skillName: String, skillVersion: Int64) async throws(Langfuse.Failure) -> Langfuse.DeleteSkillVersionResponse
        }
    }
}

extension LangfuseContracts.API.Skills.Versions: HTTP.Interface {}

extension LangfuseContracts.API.Skills.Versions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/public/skills"
        \.skillName
        "versions"
        \.skillVersion
        HTTP.Body.json(LangfuseContracts.API.Skills.Versions.Request.Update.self)
    }
}

extension LangfuseContracts.API.Skills.Versions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/skills"
        \.skillName
        "versions"
        \.skillVersion
    }
}

extension LangfuseContracts.API.Skills.Versions {
    public enum Request {}
}

extension LangfuseContracts.API.Skills.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var labels: [String]

        public init(labels: [String]) {
            self.labels = labels
        }
    }
}
