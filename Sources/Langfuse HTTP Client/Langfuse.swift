#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_7617
    public import IETF_RFC_9110
    public import Langfuse

    extension Langfuse {
        public static func origin(of region: Langfuse.Region) -> IETF.RFC.`3986`.URI {
            switch region {
            case .europe: IETF.RFC.`3986`.URI(unchecked: "https://cloud.langfuse.com")
            case .unitedStates: IETF.RFC.`3986`.URI(unchecked: "https://us.cloud.langfuse.com")
            case .japan: IETF.RFC.`3986`.URI(unchecked: "https://jp.cloud.langfuse.com")
            case .hipaa: IETF.RFC.`3986`.URI(unchecked: "https://hipaa.cloud.langfuse.com")
            }
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            public publicKey: Langfuse.Key.Public,
            secret: Langfuse.Key.Secret,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let basic: IETF.RFC.`7617`.Basic
            do throws(IETF.RFC.`7617`.Basic.Error) {
                basic = try IETF.RFC.`7617`.Basic(userID: publicKey.description, password: secret.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: "the public key holds a colon")
            }
            return try client.origin(origin).basic(basic)
        }
    }
#endif
