public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangfuseContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var auditLogExport: LangfuseContracts.API.Organizations.AuditLogExport { get }
            var llmConnections: LangfuseContracts.API.Organizations.LlmConnections { get }
            var models: LangfuseContracts.API.Organizations.Models { get }
            var memberships: LangfuseContracts.API.Organizations.Memberships { get }
            var projects: LangfuseContracts.API.Organizations.Projects { get }
            var apiKeys: LangfuseContracts.API.Organizations.ApiKeys { get }
        }
    }
}

extension LangfuseContracts.API.Organizations: HTTP.Interface {}
