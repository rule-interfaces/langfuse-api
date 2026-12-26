public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Langfuse_Types

extension LangfuseContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scores: Scores.Interface, Sendable {
        public protocol Interface {
            func create(_ request: [Langfuse.CreateScoreRequest]) async throws(Langfuse.Failure) -> Langfuse.CreateScoresResponse
            func delete(scoreId: String) async throws(Langfuse.Failure)
        }
    }
}

extension LangfuseContracts.API.Scores: HTTP.Interface {}

extension LangfuseContracts.API.Scores.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/public/scores"
        HTTP.Body.json([Langfuse.CreateScoreRequest].self)
    }
}

extension LangfuseContracts.API.Scores.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/public/scores"
        \.scoreId
    }
}
