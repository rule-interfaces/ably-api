import Ably
import Ably_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Ably.API.Laws Tests` {}

extension `Ably.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Ably.API.Call = .channels(.object(.publish(.init(channelId: "votes", .operation(.operationCounterInc(.init(counterInc: .init(number: 1), objectId: "root")))))))
        let api = Ably.API(sending: { request in
            guard request.target.reference == "/channels/votes/object" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"messageId":"TJPWHhMTrF:0","channel":"votes","objectIds":["root"]}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Ably.API.router.request(for: call).target.reference == "/channels/votes/object")
        #expect(try Ably.API.Laws.reads(call))
        _ = try await Ably.Path(api).channel("votes").object.publish(.operation(.operationCounterInc(.init(counterInc: .init(number: 1), objectId: "root"))))
    }
}
