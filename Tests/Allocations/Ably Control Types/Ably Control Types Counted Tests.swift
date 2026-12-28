#if (os(macOS) || os(Linux)) && !DEBUG
    import Ably_Access
    import Ably_Control_Types
    import Benchmark
    import Byte
    import JSON
    import Testing

    extension Allocations {
        private static func parsed(by alternative: Ably.Control.Alternatives<Bool>, from bytes: Swift.Span<Byte>) throws(JSON.Error) -> Bool {
            var stream = JSON.Span.Stream(bytes)
            return try alternative.parse(&stream)
        }

        @Test
        func `Parsing an alternative`() {
            let alternative = Ably.Control.Alternatives<Bool>(read: { (_: JSON) throws(JSON.Error) in true }, write: { (_: Bool) throws(JSON.Error) in .null })
            let bytes: [Byte] = "null".utf8.map(Byte.init(bitPattern:))
            Self.record("Ably.Control.Alternatives.parse(_:)", expected: 0) {
                do throws(JSON.Error) {
                    Benchmark.consume(try Self.parsed(by: alternative, from: bytes.span))
                } catch {}
            }
        }
    }
#endif
