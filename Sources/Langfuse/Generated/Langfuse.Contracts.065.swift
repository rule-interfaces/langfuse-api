public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangfuseContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var annotationQueues: LangfuseContracts.API.AnnotationQueues { get }
            var organizations: LangfuseContracts.API.Organizations { get }
            var integrations: LangfuseContracts.API.Integrations { get }
            var comments: LangfuseContracts.API.Comments { get }
            var datasetItems: LangfuseContracts.API.DatasetItems { get }
            var v2: LangfuseContracts.API.V2 { get }
            var experiments: LangfuseContracts.API.Experiments { get }
            var experimentItems: LangfuseContracts.API.ExperimentItems { get }
            var feedback: LangfuseContracts.API.Feedback { get }
            var health: LangfuseContracts.API.Health { get }
            var llmConnections: LangfuseContracts.API.LlmConnections { get }
            var media: LangfuseContracts.API.Media { get }
            var models: LangfuseContracts.API.Models { get }
            var otel: LangfuseContracts.API.Otel { get }
            var projects: LangfuseContracts.API.Projects { get }
            var v3: LangfuseContracts.API.V3 { get }
            var scim: LangfuseContracts.API.Scim { get }
            var scoreConfigs: LangfuseContracts.API.ScoreConfigs { get }
            var scores: LangfuseContracts.API.Scores { get }
            var skills: LangfuseContracts.API.Skills { get }
            var traces: LangfuseContracts.API.Traces { get }
            var unstable: LangfuseContracts.API.Unstable { get }
        }
    }
}

extension LangfuseContracts.API: HTTP.Interface {}
