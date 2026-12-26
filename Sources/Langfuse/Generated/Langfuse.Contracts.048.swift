import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Langfuse_Types

extension LangfuseContracts.API.Skills.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LangfuseContracts.API.Skills.Files.Content.Request.GetQuery) async throws(Langfuse.Failure) -> Langfuse.SkillFileContentsResponse
        }
    }
}

extension LangfuseContracts.API.Skills.Files.Content: HTTP.Interface {}

extension LangfuseContracts.API.Skills.Files.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/skills/files/content"
        HTTP.Query.form(LangfuseContracts.API.Skills.Files.Content.Request.GetQuery.self)
    }
}

extension LangfuseContracts.API.Skills.Files.Content {
    public enum Request {}
}

extension LangfuseContracts.API.Skills.Files.Content.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("sha256Hashes")
        public var sha256Hashes: String

        public init(sha256Hashes: String) {
            self.sha256Hashes = sha256Hashes
        }
    }
}
