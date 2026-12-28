#if HTTPClient
    import Ably
    import Ably_Control
    import Ably_HTTP_Client
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Ably Tests` {}

    extension `Ably Tests` {
        private static func sent(
            _ call: (HTTP.Client) async throws -> Void
        ) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .forbidden)
            }
            await #expect(throws: Ably.Failure.self) { try await call(network) }
            return try #require(asked.withLock { $0.first })
        }

        @Test
        func `the client sends a whole chat message to the realtime host, with the key as Basic credentials`() async throws {
            let request = try await Self.sent { network in
                let client = try Ably.client(at: Ably.realtime(), key: "app.id:secret", over: network)
                let ably = Ably.Path(Ably.API(over: client))
                _ = try await ably.chat("v4").room("room").messages.create(.init(clientId: "me"), .init(), .init(text: "Hello"))
            }

            #expect(request.method == .post)
            #expect(request.target.reference == "https://main.realtime.ably.net/chat/v4/rooms/room/messages?clientId=me")
            #expect(request.headers[.authorization].map(\.text) == ["Basic YXBwLmlkOnNlY3JldA=="])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"text":"Hello"}"#)
        }

        @Test
        func `the client of the Control API sends its access token as a bearer token`() async throws {
            let request = try await Self.sent { network in
                let client = try Ably.client(at: Ably.control(), accessToken: "token", over: network)
                let control = Ably.Control.Path(Ably.Control.API(over: client))
                _ = try await control.account("account").apps.list()
            }

            #expect(request.method == .get)
            #expect(request.target.reference == "https://control.ably.net/v1/accounts/account/apps")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer token"])
        }

        @Test
        func `the chat headers name the client`() async throws {
            let request = try await Self.sent { network in
                let client = try Ably.client(at: Ably.realtime(), token: "abc", over: network)
                let ably = Ably.Path(Ably.API(over: client))
                _ = try await ably.chat("v4").room("room").occupancy.get(.init(), .init(xAblyClientId: "me"))
            }

            #expect(request.headers[IETF.RFC.`9110`.Field.Name(unchecked: "X-Ably-ClientId")].map(\.text) == ["me"])
        }

        @Test
        func `a key without a colon is refused`() throws {
            #expect(throws: IETF.RFC.`9110`.Field.Error.self) {
                _ = try Ably.client(at: Ably.realtime(), key: "no-colon", over: HTTP.Client.answered { _ in .init(status: .ok) })
            }
        }
    }
#endif
