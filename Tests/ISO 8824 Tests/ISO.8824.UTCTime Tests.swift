import Testing

@testable import ISO_8824

enum `ISO.8824.UTCTime Tests` {}

extension `ISO.8824.UTCTime Tests` {
    @Suite
    struct Test {}
}

extension `ISO.8824.UTCTime Tests`.Test {
    @Test
    func `comparisons order by component significance`() throws {
        enum ExpectedComparisonResult {
            case lessThan
            case equal
            case greaterThan
        }

        let original = try ISO.`8824`.UTCTime(
            year: 2020,
            month: 03,
            day: 03,
            hours: 03,
            minutes: 03,
            seconds: 03
        )

        func modify(
            of time: ISO.`8824`.UTCTime,
            year: Cardinal? = nil,
            month: Cardinal? = nil,
            day: Cardinal? = nil,
            hours: Cardinal? = nil,
            minutes: Cardinal? = nil,
            seconds: Cardinal? = nil
        ) throws -> ISO.`8824`.UTCTime {
            try ISO.`8824`.UTCTime(
                year: year ?? time.year,
                month: month ?? time.month,
                day: day ?? time.day,
                hours: hours ?? time.hours,
                minutes: minutes ?? time.minutes,
                seconds: seconds ?? time.seconds
            )
        }

        let replacements: [(ISO.`8824`.UTCTime, Cardinal) throws -> ISO.`8824`.UTCTime] = [
            { try modify(of: $0, year: $1) },
            { try modify(of: $0, month: $1) },
            { try modify(of: $0, day: $1) },
            { try modify(of: $0, hours: $1) },
            { try modify(of: $0, minutes: $1) },
            { try modify(of: $0, seconds: $1) },
        ]

        var transformationsAndResults: [(ISO.`8824`.UTCTime, ExpectedComparisonResult)] = []
        transformationsAndResults.append((original, .equal))

        for (index, replace) in replacements.enumerated() {
            let (larger, smaller): (Cardinal, Cardinal) = index == 0 ? (2021, 2019) : (4, 2)
            transformationsAndResults.append((try replace(original, larger), .greaterThan))
            transformationsAndResults.append((try replace(original, smaller), .lessThan))
        }

        transformationsAndResults.append(
            (
                try ISO.`8824`.UTCTime(
                    year: 2019,
                    month: 08,
                    day: 08,
                    hours: 08,
                    minutes: 08,
                    seconds: 08
                ),
                .lessThan
            )
        )

        for (newValue, expectedResult) in transformationsAndResults {
            switch expectedResult {
            case .lessThan:
                #expect(newValue < original)
                #expect(newValue <= original)
                #expect(original > newValue)
                #expect(original >= newValue)

            case .equal:
                #expect(newValue >= original)
                #expect(original >= newValue)
                #expect(newValue <= original)
                #expect(original <= newValue)

            case .greaterThan:
                #expect(newValue > original)
                #expect(newValue >= original)
                #expect(original < newValue)
                #expect(original <= newValue)
            }
        }
    }
}
