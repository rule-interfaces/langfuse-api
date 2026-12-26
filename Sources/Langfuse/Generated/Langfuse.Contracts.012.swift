public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangfuseContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integrations: Integrations.Interface, Sendable {
        public protocol Interface {
            var blobStorage: LangfuseContracts.API.Integrations.BlobStorage { get }
        }
    }
}

extension LangfuseContracts.API.Integrations: HTTP.Interface {}
