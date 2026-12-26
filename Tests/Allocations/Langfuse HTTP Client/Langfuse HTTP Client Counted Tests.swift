#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Langfuse
    import Langfuse_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Origin of a region`() {
            Self.record("Langfuse.origin(of:)", expected: 2) {
                Benchmark.consume(Langfuse.origin(of: .europe))
            }
        }

        @Test
        func `Client with both keys`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://cloud.langfuse.com")
            let publicKey: Langfuse.Key.Public = "pk"
            let secret: Langfuse.Key.Secret = "sk"
            Self.record("Langfuse.client(at:public:secret:over:)", expected: 8) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Langfuse.client(at: origin, public: publicKey, secret: secret, over: network))
                } catch {}
            }
        }
    }
#endif
