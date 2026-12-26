public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Langfuse_Types

extension LangfuseContracts.API.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Langfuse.Failure) -> Langfuse.OrganizationProjectsResponse
        }
    }
}

extension LangfuseContracts.API.Organizations.Projects: HTTP.Interface {}

extension LangfuseContracts.API.Organizations.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/organizations/projects"
    }
}
