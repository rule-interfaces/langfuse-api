public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangfuseContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unstable: Unstable.Interface, Sendable {
        public protocol Interface {
            var organizations: LangfuseContracts.API.Unstable.Organizations { get }
            var dashboardWidgets: LangfuseContracts.API.Unstable.DashboardWidgets { get }
            var dashboards: LangfuseContracts.API.Unstable.Dashboards { get }
            var topicMaps: LangfuseContracts.API.Unstable.TopicMaps { get }
            var topicMapPreviews: LangfuseContracts.API.Unstable.TopicMapPreviews { get }
            var topicFacets: LangfuseContracts.API.Unstable.TopicFacets { get }
            var topics: LangfuseContracts.API.Unstable.Topics { get }
            var topicSummaries: LangfuseContracts.API.Unstable.TopicSummaries { get }
            var topicAssignments: LangfuseContracts.API.Unstable.TopicAssignments { get }
        }
    }
}

extension LangfuseContracts.API.Unstable: HTTP.Interface {}
