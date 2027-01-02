import Ably
import Ably_Control
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `Ably.API Tests` {}

extension `Ably.API Tests` {
    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = [Byte](utf8: text)
        return try JSON.coder.parse(bytes.span)
    }

    static func sorted(_ text: Swift.String) throws -> Swift.String {
        try JSON.parse(text).serialize(keys: .sorted)
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> Ably.Path {
        Ably.Path(
            Ably.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: [Byte](utf8: body))
            })
        )
    }

    @Test
    func `the example of a counter increment by object id is read and written`() throws {
        let example = #"{"counterInc":{"number":1},"objectId":"counter:iVji62_MW_j4dShuJbr2fmsP2D8MyCs6tFqON9-xAkc@1745828645269"}"#
        let operation = try Ably.OperationRequest.coder.parse(json: Self.json(example))

        guard case .operation(.operationCounterInc) = operation else {
            Issue.record("read as \(operation)")
            return
        }
        let written = #"{"counterInc":{"number":1.0},"objectId":"counter:iVji62_MW_j4dShuJbr2fmsP2D8MyCs6tFqON9-xAkc@1745828645269"}"#
        #expect(try Ably.OperationRequest.coder.json(operation).serialize(keys: .sorted) == written)
    }

    @Test
    func `the example of a compact object is read as a map of counters`() async throws {
        let ably = Self.answering(.ok, #"{"votes":{"up":5,"down":10}}"#)

        let reply = try await ably.channel("my-channel").object.get()

        guard case .liveMapCompact(let entries) = reply, case .liveMapCompact(let votes) = entries["votes"] else {
            Issue.record("read as \(reply)")
            return
        }
        #expect(try votes.serialize(keys: .sorted) == Self.sorted(#"{"up":5,"down":10}"#))
    }

    @Test
    func `the example of a full counter object is read as one`() async throws {
        let id = "counter:JbZYiHnw0ORAyzzLSQahVik31iBDL_ehJNpTEF3qwg8@1745828651669"
        let ably = Self.answering(.ok, #"{"objectId":"\#(id)","counter":{"data":{"number":10}}}"#)

        let reply = try await ably.channel("my-channel").object(id).get()

        guard case .liveCounterObjectV2(let counter) = reply else {
            Issue.record("read as \(reply)")
            return
        }
        #expect(counter.objectId == id)
        #expect(counter.counter.data.number == 10)
    }

    @Test
    func `a chat message is read with its times as whole numbers`() throws {
        let example = #"{"text":"Hello world!","clientId":"user123","serial":"01726232498871-001@abcdefghij:001","timestamp":1741973127428,"action":"message.create"}"#
        let message = try Ably.Message.coder.parse(json: Self.json(example))

        #expect(message.clientId == "user123")
        #expect(message.timestamp == 1_741_973_127_428)
        #expect(try Ably.Message.coder.json(message).serialize(keys: .sorted) == Self.sorted(example))
    }

    @Test
    func `an HTTP rule of the Control API is read as one`() throws {
        let example =
            #"{"id":"83IzLC","appId":"28GY6a","version":"1.2","status":"enabled","created":1602844091815,"modified":1602844091815,"ruleType":"http","requestMode":"single","source":{"channelFilter":"^my-channel.*","type":"channel.message"},"target":{"url":"https://example.com/webhooks","headers":[{"name":"User-Agent","value":"my-agent"}],"signingKeyId":"bw66AB","enveloped":true,"format":"json"}}"#
        let rule = try Ably.Control.RuleResponse.coder.parse(json: Self.json(example))

        guard case .httpRuleResponse(let http) = rule else {
            Issue.record("read as \(rule)")
            return
        }
        #expect(http.created == 1_602_844_091_815)
    }

    @Test(
        arguments: [
            (#"{"error":{"message":"Token expired","statusCode":401,"code":40142}}"#, 40142, "Token expired"),
            (#"{"message":"Unauthorized","code":40100,"statusCode":401}"#, 40100, "Unauthorized"),
            ("Bad Gateway", nil, nil),
        ] as [(Swift.String, Swift.Int?, Swift.String?)]
    )
    func `a refusal gives Ably's code and words`(body: Swift.String, code: Swift.Int?, reason: Swift.String?) async {
        let ably = Self.answering(.unauthorized, body)

        await #expect(throws: Ably.Failure.refused(.unauthorized, code: code, reason: reason)) {
            _ = try await ably.channel("c").object.get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Ably.Failure.refused(.badRequest, code: 40000, reason: "Bad request")
        var response = HTTP.Router.Response(status: .ok)
        try Ably.Failure.refusal.serialize(failure, into: &response)

        #expect(try Ably.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `a network that fails is unreachable`() {
        #expect(Ably.Failure.unreachable(CancellationError()) == .unreachable)
    }

    @Test
    func `an answer that cannot be read is unreadable`() async {
        let ably = Self.answering(.ok, "not JSON")

        await #expect(throws: Ably.Failure.unreadable) {
            _ = try await ably.channel("c").object.get()
        }
    }

    @Test
    func `a key and the tokens do not show their values`() {
        let key: Ably.Key = "app.id:secret"
        let token: Ably.Token = "secret"
        let control: Ably.Control.Token = "secret"

        #expect("\(key)" == "Ably.Key(hidden)")
        #expect("\(token)" == "Ably.Token(hidden)")
        #expect("\(control)" == "Ably.Control.Token(hidden)")
        #expect(Mirror(reflecting: key).children.isEmpty)
        #expect(Mirror(reflecting: token).children.isEmpty)
        #expect(Mirror(reflecting: control).children.isEmpty)
    }
}
