public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangfuseContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V3: V3.Interface, Sendable {
        public protocol Interface {
            var prompts: LangfuseContracts.API.V3.Prompts { get }
            var scores: LangfuseContracts.API.V3.Scores { get }
        }
    }
}

extension LangfuseContracts.API.V3: HTTP.Interface {}
