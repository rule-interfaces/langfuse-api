public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangfuseContracts.API.Unstable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var billableUnits: LangfuseContracts.API.Unstable.Organizations.BillableUnits { get }
        }
    }
}

extension LangfuseContracts.API.Unstable.Organizations: HTTP.Interface {}
