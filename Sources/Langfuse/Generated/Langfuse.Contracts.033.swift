public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangfuseContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Otel: Otel.Interface, Sendable {
        public protocol Interface {
            var v1: LangfuseContracts.API.Otel.V1 { get }
        }
    }
}

extension LangfuseContracts.API.Otel: HTTP.Interface {}
