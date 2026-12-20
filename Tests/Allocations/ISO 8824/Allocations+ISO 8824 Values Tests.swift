#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ISO_8824
    import Testing

    extension Allocations {
        @Test
        func `ISO 8824 string literals counted by hand`() {
            Self.record("ISO.`8824`.BMPString.init(stringLiteral:)", expected: 1) {
                Benchmark.consume(ISO.`8824`.BMPString(stringLiteral: "a string longer than fifteen bytes"))
            }
            Self.record("ISO.`8824`.IA5String.init(stringLiteral:)", expected: 1) {
                Benchmark.consume(ISO.`8824`.IA5String(stringLiteral: "a string longer than fifteen bytes"))
            }
            Self.record("ISO.`8824`.PrintableString.init(stringLiteral:)", expected: 1) {
                Benchmark.consume(ISO.`8824`.PrintableString(stringLiteral: "a string longer than fifteen bytes"))
            }
            Self.record("ISO.`8824`.UTF8String.init(stringLiteral:)", expected: 1) {
                Benchmark.consume(ISO.`8824`.UTF8String(stringLiteral: "a string longer than fifteen bytes"))
            }
            Self.record("ISO.`8824`.UniversalString.init(stringLiteral:)", expected: 1) {
                Benchmark.consume(ISO.`8824`.UniversalString(stringLiteral: "a string longer than fifteen bytes"))
            }
            Self.record("ISO.`8824`.VisibleString.init(stringLiteral:)", expected: 1) {
                Benchmark.consume(ISO.`8824`.VisibleString(stringLiteral: "a string longer than fifteen bytes"))
            }
        }

        @Test
        func `ISO 8824 bit strings and object identifiers counted by hand`() throws {
            let bits = try ISO.`8824`.BitString(bytes: [0xA0, 0x80], paddingBits: 4)
            Self.record("ISO.`8824`.BitString.bytes", expected: 0) {
                Benchmark.consume(bits.bytes)
            }
            Self.record("ISO.`8824`.BitString.paddingBits", expected: 0) {
                Benchmark.consume(bits.paddingBits)
            }
            let components: [UInt] = [1, 2, 840, 113549, 1, 1, 11]
            Self.record("ISO.`8824`.ObjectIdentifier.init(elements:)", expected: 1) {
                do { Benchmark.consume(try ISO.`8824`.ObjectIdentifier(elements: components)) } catch {}
            }
        }

        @Test
        func `ISO 8824 generalized times counted by hand`() throws {
            let raw: ArraySlice<UInt8> = [0x35]
            Self.record("ISO.`8824`.GeneralizedTime.init(year:month:day:hours:minutes:seconds:fractionalSeconds:)", expected: 1) {
                do {
                    Benchmark.consume(
                        try ISO.`8824`.GeneralizedTime(
                            year: 2026,
                            month: 12,
                            day: 20,
                            hours: 16,
                            minutes: 7,
                            seconds: 30,
                            fractionalSeconds: 0.5
                        )
                    )
                } catch {}
            }
            Self.record("ISO.`8824`.GeneralizedTime.init(year:month:day:hours:minutes:seconds:rawFractionalSeconds:)", expected: 1) {
                do {
                    Benchmark.consume(
                        try ISO.`8824`.GeneralizedTime(
                            year: 2026,
                            month: 12,
                            day: 20,
                            hours: 16,
                            minutes: 7,
                            seconds: 30,
                            rawFractionalSeconds: raw
                        )
                    )
                } catch {}
            }
            let time = try ISO.`8824`.GeneralizedTime(
                year: 2026,
                month: 12,
                day: 20,
                hours: 16,
                minutes: 7,
                seconds: 30,
                fractionalSeconds: 0.5
            )
            let later = try ISO.`8824`.GeneralizedTime(
                year: 2026,
                month: 12,
                day: 20,
                hours: 16,
                minutes: 7,
                seconds: 31,
                fractionalSeconds: 0
            )
            Self.record("ISO.`8824`.GeneralizedTime.year", expected: 0) { Benchmark.consume(time.year) }
            Self.record("ISO.`8824`.GeneralizedTime.month", expected: 0) { Benchmark.consume(time.month) }
            Self.record("ISO.`8824`.GeneralizedTime.day", expected: 0) { Benchmark.consume(time.day) }
            Self.record("ISO.`8824`.GeneralizedTime.hours", expected: 0) { Benchmark.consume(time.hours) }
            Self.record("ISO.`8824`.GeneralizedTime.minutes", expected: 0) { Benchmark.consume(time.minutes) }
            Self.record("ISO.`8824`.GeneralizedTime.seconds", expected: 0) { Benchmark.consume(time.seconds) }
            Self.record("ISO.`8824`.GeneralizedTime.fractionalSeconds", expected: 0) {
                Benchmark.consume(time.fractionalSeconds)
            }
            Self.record("ISO.`8824`.GeneralizedTime.rawFractionalSeconds", expected: 0) {
                Benchmark.consume(time.rawFractionalSeconds)
            }
            Self.record("ISO.`8824`.GeneralizedTime.<(_:_:)", expected: 0) { Benchmark.consume(time < later) }
        }

        @Test
        func `ISO 8824 UTC times counted by hand`() throws {
            Self.record("ISO.`8824`.UTCTime.init(year:month:day:hours:minutes:seconds:)", expected: 0) {
                do {
                    Benchmark.consume(try ISO.`8824`.UTCTime(year: 2026, month: 12, day: 20, hours: 16, minutes: 7, seconds: 30))
                } catch {}
            }
            let time = try ISO.`8824`.UTCTime(year: 2026, month: 12, day: 20, hours: 16, minutes: 7, seconds: 30)
            let later = try ISO.`8824`.UTCTime(year: 2026, month: 12, day: 20, hours: 16, minutes: 7, seconds: 31)
            Self.record("ISO.`8824`.UTCTime.year", expected: 0) { Benchmark.consume(time.year) }
            Self.record("ISO.`8824`.UTCTime.month", expected: 0) { Benchmark.consume(time.month) }
            Self.record("ISO.`8824`.UTCTime.day", expected: 0) { Benchmark.consume(time.day) }
            Self.record("ISO.`8824`.UTCTime.hours", expected: 0) { Benchmark.consume(time.hours) }
            Self.record("ISO.`8824`.UTCTime.minutes", expected: 0) { Benchmark.consume(time.minutes) }
            Self.record("ISO.`8824`.UTCTime.seconds", expected: 0) { Benchmark.consume(time.seconds) }
            Self.record("ISO.`8824`.UTCTime.<(_:_:)", expected: 0) { Benchmark.consume(time < later) }
        }

        @Test
        func `ISO 8824 integer bytes counted by hand`() {
            let bytes = ISO.`8824`.Integer.Bytes(0x01_0203 as Int)
            let first = bytes.startIndex
            let last = bytes.index(before: bytes.endIndex)
            Self.record("ISO.`8824`.Integer.Bytes.subscript(_:)", expected: 0) { Benchmark.consume(bytes[first]) }
            Self.record("ISO.`8824`.Integer.Bytes.Index.<(_:_:)", expected: 0) { Benchmark.consume(first < last) }
            Self.record("ISO.`8824`.Integer.Bytes.Index.>(_:_:)", expected: 0) { Benchmark.consume(first > last) }
            Self.record("ISO.`8824`.Integer.Bytes.Index.<=(_:_:)", expected: 0) { Benchmark.consume(first <= last) }
            Self.record("ISO.`8824`.Integer.Bytes.Index.>=(_:_:)", expected: 0) { Benchmark.consume(first >= last) }
            Self.record("ISO.`8824`.Integer.Bytes.Index.advanced(by:)", expected: 0) {
                Benchmark.consume(first.advanced(by: 1))
            }
            Self.record("ISO.`8824`.Integer.Bytes.Index.distance(to:)", expected: 0) {
                Benchmark.consume(first.distance(to: last))
            }
        }
    }
#endif
