#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import IETF_RFC_6891
    import Testing

    extension Allocations {
        @Test
        func `OPT.serialize(_:into:) grows a new buffer once`() {
            Self.record("IETF.RFC.`6891`.OPT.serialize(_:into:)", expected: 1) {
                var buffer: [Byte] = []
                IETF.RFC.`6891`.OPT.serialize(IETF.RFC.`6891`.OPT.dnssec, into: &buffer)
                Benchmark.consume(buffer)
            }
        }
    }
#endif
