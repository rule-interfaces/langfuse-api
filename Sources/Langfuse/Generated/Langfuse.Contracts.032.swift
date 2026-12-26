public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangfuseContracts.API.Otel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var traces: LangfuseContracts.API.Otel.V1.Traces { get }
        }
    }
}

extension LangfuseContracts.API.Otel.V1: HTTP.Interface {}
