#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import IETF_RFC_6891
    import Testing

    extension Allocations {
        @Test
        func `Option.serialize(_:into:) grows a new buffer once`() throws {
            let option = try IETF.RFC.`6891`.Option(code: .cookie, data: [Byte](repeating: Byte(0), count: 8))
            Self.record("IETF.RFC.`6891`.Option.serialize(_:into:)", expected: 1) {
                var buffer: [Byte] = []
                IETF.RFC.`6891`.Option.serialize(option, into: &buffer)
                Benchmark.consume(buffer)
            }
        }
    }
#endif
