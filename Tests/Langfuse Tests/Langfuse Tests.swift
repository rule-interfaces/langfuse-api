#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Langfuse
    import Langfuse_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `Langfuse Tests` {}

    extension `Langfuse Tests` {
        @Test
        func `the client sends a whole request to the region, with both keys`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"id":"c1"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Langfuse.client(at: Langfuse.origin(of: .europe), public: "pk-lf-1", secret: "sk-lf-2", over: network)
            _ = try await Langfuse.Path(Langfuse.API(over: client)).comments.create(projectId: "p", objectType: "TRACE", objectId: "t", content: "hello")
            let request = try #require(asked.withLock { $0.first })

            #expect(request.method == .post)
            #expect(request.target.reference == "https://cloud.langfuse.com/api/public/comments")
            #expect(request.headers[.authorization].map(\.text) == ["Basic cGstbGYtMTpzay1sZi0y"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"projectId":"p","objectType":"TRACE","objectId":"t","content":"hello"}"#
            )
        }

        @Test
        func `each region has its own origin`() {
            #expect(
                Langfuse.Region.allCases.map { Langfuse.origin(of: $0).value } == [
                    "https://cloud.langfuse.com",
                    "https://us.cloud.langfuse.com",
                    "https://jp.cloud.langfuse.com",
                    "https://hipaa.cloud.langfuse.com",
                ]
            )
        }
    }
#endif
