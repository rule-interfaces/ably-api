import Ably_Control
import Ably_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Ably.Control.API.Laws Tests` {}

extension `Ably.Control.API.Laws Tests` {
    @Test
    func `the router reads a call of the Control API back as it printed it`() throws {
        let call: Ably.Control.API.Call = .accounts(.stats(.list(.init(accountId: "account", .init()))))

        #expect(try Ably.Control.API.router.request(for: call).target.reference == "/v1/accounts/account/stats")
        #expect(try Ably.Control.API.Laws.reads(call))
    }
}
