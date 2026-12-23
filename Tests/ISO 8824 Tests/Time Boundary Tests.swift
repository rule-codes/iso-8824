import ISO_8824
import Testing

enum `Time Boundary Tests` {}

extension `Time Boundary Tests` {
    @Suite
    struct `ASN.1 time boundaries` {
        private func utc(_ year: Int, _ month: Int = 1, _ day: Int = 1, _ h: Int = 0, _ m: Int = 0, _ s: Int = 0) throws(ISO.`8824`.`1`.Error) -> ISO.`8824`.`1`.UTCTime {
            try ISO.`8824`.`1`.UTCTime(year: year, month: month, day: day, hours: h, minutes: m, seconds: s)
        }

        private func generalized(_ year: Int, _ month: Int, _ day: Int) throws(ISO.`8824`.`1`.Error) -> ISO.`8824`.`1`.GeneralizedTime {
            try ISO.`8824`.`1`.GeneralizedTime(year: year, month: month, day: day, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0)
        }

        @Test
        func `UTCTime accepts exactly 1950 through 2049`() throws {
            _ = try utc(1950)
            _ = try utc(2049, 12, 31, 23, 59, 59)
            #expect(throws: ISO.`8824`.`1`.Error.self) { try utc(1949, 12, 31, 23, 59, 59) }
            #expect(throws: ISO.`8824`.`1`.Error.self) { try utc(2050) }
        }

        @Test
        func `February 29 follows the Gregorian leap rules`() throws {
            _ = try generalized(2000, 2, 29)
            _ = try generalized(2024, 2, 29)
            #expect(throws: ISO.`8824`.`1`.Error.self) { try generalized(1900, 2, 29) }
            #expect(throws: ISO.`8824`.`1`.Error.self) { try generalized(2100, 2, 29) }
            #expect(throws: ISO.`8824`.`1`.Error.self) { try generalized(2023, 2, 29) }
        }

        @Test
        func `components take any integer type`() throws {
            let utc = try ISO.`8824`.`1`.UTCTime(
                year: UInt16(2024),
                month: UInt8(2),
                day: Int8(29),
                hours: Int32(23),
                minutes: UInt(59),
                seconds: Int64(60)
            )
            #expect(utc == (try self.utc(2024, 2, 29, 23, 59, 60)))
            let generalized = try ISO.`8824`.`1`.GeneralizedTime(
                year: UInt16(9999),
                month: UInt8(12),
                day: UInt8(31),
                hours: 0,
                minutes: 0,
                seconds: 0,
                fractionalSeconds: 0
            )
            #expect(generalized.year == 9999)
            #expect(throws: ISO.`8824`.`1`.Error.self) {
                try ISO.`8824`.`1`.UTCTime(year: UInt64.max, month: 1, day: 1, hours: 0, minutes: 0, seconds: 0)
            }
        }

        @Test
        func `each component rejects the first value past its range`() {
            #expect(throws: ISO.`8824`.`1`.Error.self) { try utc(2000, 0) }
            #expect(throws: ISO.`8824`.`1`.Error.self) { try utc(2000, 13) }
            #expect(throws: ISO.`8824`.`1`.Error.self) { try utc(2000, 4, 31) }
            #expect(throws: ISO.`8824`.`1`.Error.self) { try utc(2000, 1, 0) }
            #expect(throws: ISO.`8824`.`1`.Error.self) { try utc(2000, 1, 1, 24) }
            #expect(throws: ISO.`8824`.`1`.Error.self) { try utc(2000, 1, 1, 0, 60) }
            #expect(throws: ISO.`8824`.`1`.Error.self) { try utc(2000, 1, 1, 0, 0, -1) }
        }

        @Test
        func `seconds may be 0 through 61 in both time types`() throws {
            _ = try utc(2000, 1, 1, 0, 0, 0)
            _ = try utc(2000, 1, 1, 23, 59, 61)
            #expect(throws: ISO.`8824`.`1`.Error.self) { try utc(2000, 1, 1, 23, 59, 62) }
            let generalized = try ISO.`8824`.`1`.GeneralizedTime(year: 2000, month: 1, day: 1, hours: 23, minutes: 59, seconds: 61, fractionalSeconds: 0)
            #expect(generalized.seconds == 61)
        }
    }
}
