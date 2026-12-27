import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Langfuse
import Langfuse_Test_Support
import Testing

@Suite struct `Langfuse.API Tests` {}

extension `Langfuse.API Tests` {
    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> Langfuse.Path {
        Langfuse.Path(
            Langfuse.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `scores are sent as one score or as a list of them`() throws {
        let score = Langfuse.CreateScoreRequest(name: "quality", value: .number(1))
        let one = #"{"name":"quality","value":1.0}"#
        for (request, body) in [(Langfuse.CreateScoresRequest.createScoreRequest(score), one), (.list([score, score]), "[\(one),\(one)]")] {
            let sent = try Langfuse.API.router.request(for: .scores(.create(request)))

            #expect(Swift::String(decoding: (sent.content ?? []).map(\.bitPattern), as: UTF8.self) == body)
            #expect(try Langfuse.API.router.call(for: sent) == .scores(.create(request)))
        }
    }

    @Test
    func `a page of a list gives its items and its bounds`() async throws {
        let langfuse = Self.answering(.ok, #"{"data":[],"meta":{"page":2,"limit":10,"totalItems":11,"totalPages":2}}"#)
        let page = try await langfuse.annotationQueues.list(page: 2, limit: 10)

        #expect(page.data.isEmpty)
        #expect(page.meta.totalItems == 11)
    }

    @Test
    func `several scores are sent as a list`() throws {
        let call = Langfuse.API.Call.scores(.create(.list([])))
        let request = try Langfuse.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/api/public/scores")
    }

    @Test(
        arguments: [
            (Langfuse.API.Call.annotationQueues(.list(.init(.init(page: 2)))), "/api/public/annotation-queues?page=2"),
            (Langfuse.API.Call.health(.get(.init())), "/api/public/health"),
            (Langfuse.API.Call.v2(.prompts(.get(.init(promptName: "greeting", .init())))), "/api/public/v2/prompts/greeting"),
        ]
    )
    func `calls are written and read back`(call: Langfuse.API.Call, reference: Swift.String) throws {
        #expect(try Langfuse.API.router.request(for: call).target.reference == reference)
        #expect(try Langfuse.API.Laws.reads(call))
    }

    @Test(
        arguments: [
            (#"{"message":"Invalid credentials","error":"UnauthorizedError"}"#, "UnauthorizedError", "Invalid credentials"),
            (#"{"message":"Invalid request data","error":[{"path":["limit"]}]}"#, nil, "Invalid request data"),
            (#"{"message":"Not found","code":"resource_not_found"}"#, "resource_not_found", "Not found"),
            (#"{"error":"Invalid public key"}"#, nil, "Invalid public key"),
            (#"{"schemas":["urn:ietf:params:scim:api:messages:2.0:Error"],"detail":"User not found","status":404}"#, nil, "User not found"),
            ("Bad Gateway", nil, nil),
        ] as [(Swift.String, Swift.String?, Swift.String?)]
    )
    func `a refusal gives Langfuse's code and words`(body: Swift.String, code: Swift.String?, reason: Swift.String?) async {
        let langfuse = Self.answering(.unauthorized, body)

        await #expect(throws: Langfuse.Failure.refused(.unauthorized, code: code, reason: reason)) {
            _ = try await langfuse.health.get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Langfuse.Failure.refused(.badRequest, code: "invalid_request", reason: "no name")
        var response = HTTP.Router.Response(status: .ok)
        try Langfuse.Failure.refusal.serialize(failure, into: &response)

        #expect(try Langfuse.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `a public and a secret key from text are those written as literals`() {
        let text = "lf"
        #expect(Langfuse.Key.Public(text) == "lf")
        #expect(Langfuse.Key.Secret(text) == "lf")
    }
}
