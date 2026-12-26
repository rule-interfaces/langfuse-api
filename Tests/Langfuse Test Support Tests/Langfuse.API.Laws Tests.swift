import Langfuse
import Langfuse_Test_Support
import Testing

@Suite struct `Langfuse.API.Laws Tests` {}

extension `Langfuse.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Langfuse.API.Call = .annotationQueues(.get(.init(queueId: "q1")))
        let api = Langfuse.API(sending: { request in
            guard request.target.reference == "/api/public/annotation-queues/q1" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(
                status: .ok,
                headers: [],
                content: #"{"id":"q1","name":"review","scoreConfigIds":[],"createdAt":"2026-12-26T00:00:00Z","updatedAt":"2026-12-26T00:00:00Z"}"#.utf8.map(
                    Byte.init(bitPattern:)
                )
            )
        })

        #expect(try Langfuse.API.router.request(for: call).target.reference == "/api/public/annotation-queues/q1")
        #expect(try Langfuse.API.Laws.reads(call))
        #expect(try await Langfuse.Path(api).annotationQueue("q1").get().name == "review")
    }
}
