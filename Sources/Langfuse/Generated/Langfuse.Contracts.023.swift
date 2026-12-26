public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangfuseContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var datasets: LangfuseContracts.API.V2.Datasets { get }
            var evaluationRules: LangfuseContracts.API.V2.EvaluationRules { get }
            var evaluators: LangfuseContracts.API.V2.Evaluators { get }
            var metrics: LangfuseContracts.API.V2.Metrics { get }
            var observations: LangfuseContracts.API.V2.Observations { get }
            var prompts: LangfuseContracts.API.V2.Prompts { get }
        }
    }
}

extension LangfuseContracts.API.V2: HTTP.Interface {}
