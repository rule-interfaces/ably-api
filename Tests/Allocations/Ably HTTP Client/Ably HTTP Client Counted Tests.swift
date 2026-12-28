#if (os(macOS) || os(Linux)) && !DEBUG
    import Ably_Access
    import Ably_HTTP_Client
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Origins`() {
            Self.record("Ably.realtime()", expected: 2) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Ably.realtime())
                } catch {}
            }
            Self.record("Ably.control()", expected: 2) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Ably.control())
                } catch {}
            }
        }

        @Test
        func `Clients with a credential`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://main.realtime.ably.net")
            let key: Ably.Key = "app.id:secret"
            let token: Ably.Token = "token"
            let accessToken: Ably.Control.Token = "token"
            Self.record("Ably.client(at:key:over:)", expected: 15) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Ably.client(at: origin, key: key, over: network))
                } catch {}
            }
            Self.record("Ably.client(at:token:over:)", expected: 11) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Ably.client(at: origin, token: token, over: network))
                } catch {}
            }
            Self.record("Ably.client(at:accessToken:over:)", expected: 11) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Ably.client(at: origin, accessToken: accessToken, over: network))
                } catch {}
            }
        }
    }
#endif
