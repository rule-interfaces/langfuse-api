public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangfuseContracts.API.Skills {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var content: LangfuseContracts.API.Skills.Files.Content { get }
        }
    }
}

extension LangfuseContracts.API.Skills.Files: HTTP.Interface {}
