#if HTTPClient
    public import Ably_Access
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110

    extension Ably {
        public static func realtime() throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://main.realtime.ably.net")
        }

        public static func control() throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://control.ably.net")
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            key: Ably.Key,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try client.origin(origin).basic(try key.credentials())
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            token: Ably.Token,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try client.origin(origin).bearer(token: token.bearer)
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            accessToken: Ably.Control.Token,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try client.origin(origin).bearer(token: accessToken.bearer)
        }
    }
#endif
