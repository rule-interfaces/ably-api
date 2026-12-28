public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BytesValue: Hashable, Sendable, JSON.Coded {
        public var bytes: IETF.RFC.`4648`.Base64.Bytes
        public var encoding: String?

        public init(bytes: IETF.RFC.`4648`.Base64.Bytes, encoding: String? = nil) {
            self.bytes = bytes
            self.encoding = encoding
        }
    }
}
