#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ISO_8824
    import Testing

    extension Allocations {
        @Test
        func `ISO 8824 strings counted by hand`() {
            let text = "a string longer than fifteen bytes"
            Self.record("ISO.`8824`.`1`.IA5String.init(_:)", expected: 1) {
                do { Benchmark.consume(try ISO.`8824`.`1`.IA5String(text)) } catch {}
            }
            Self.record("ISO.`8824`.`1`.PrintableString.init(_:)", expected: 1) {
                do { Benchmark.consume(try ISO.`8824`.`1`.PrintableString(text)) } catch {}
            }
            Self.record("ISO.`8824`.`1`.VisibleString.init(_:)", expected: 1) {
                do { Benchmark.consume(try ISO.`8824`.`1`.VisibleString(text)) } catch {}
            }
            Self.record("ISO.`8824`.`1`.UTF8String.init(_:)", expected: 1) {
                do { Benchmark.consume(try ISO.`8824`.`1`.UTF8String(text)) } catch {}
            }
        }

        @Test
        func `ISO 8824 identifiers counted by hand`() {
            let dotted = "1.2.840.113549.1.1.11"
            Self.record("ISO.`8824`.`1`.ObjectIdentifier.init(dotRepresentation:)", expected: 1) {
                do { Benchmark.consume(try ISO.`8824`.`1`.ObjectIdentifier(dotRepresentation: dotted)) } catch {}
            }
            Self.record("ISO.`8824`.`1`.Identifier.description", expected: 1) {
                Benchmark.consume(ISO.`8824`.`1`.Identifier.sequence.description)
            }
        }

        @Test
        func `ISO 8824 object identifiers counted by hand`() {
            let oid: ISO.`8824`.`1`.ObjectIdentifier = "1.2.840.113549.1.1.11"
            Self.record("ISO.`8824`.`1`.ObjectIdentifier.init(stringLiteral:)", expected: 1) {
                Benchmark.consume(ISO.`8824`.`1`.ObjectIdentifier(stringLiteral: "1.2.840.113549.1.1.11"))
            }
            Self.record("ISO.`8824`.`1`.ObjectIdentifier.init(arrayLiteral:)", expected: 1) {
                Benchmark.consume(ISO.`8824`.`1`.ObjectIdentifier(arrayLiteral: 1, 2, 840, 113549, 1, 1, 11))
            }
            Self.record("ISO.`8824`.`1`.ObjectIdentifier.oidComponents", expected: 1) {
                Benchmark.consume(oid.oidComponents)
            }
            Self.record("ISO.`8824`.`1`.ObjectIdentifier.description", expected: 1) {
                Benchmark.consume(oid.description)
            }
        }
    }
#endif
