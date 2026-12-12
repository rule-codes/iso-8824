extension ISO.`8824`.ObjectIdentifier {
    @usableFromInline
    struct Dotted: IteratorProtocol {
        @usableFromInline
        var rest: Substring.UTF8View

        @usableFromInline
        var done = false

        @usableFromInline
        var invalid = false

        @inlinable
        init(_ text: Substring.UTF8View) {
            self.rest = text
        }

        @inlinable
        mutating func next() -> UInt? {
            guard !done else { return nil }
            var value: UInt = 0
            var digits = 0
            while let byte = rest.first, byte != UInt8(ascii: ".") {
                rest = rest.dropFirst()
                guard byte >= UInt8(ascii: "0"), byte <= UInt8(ascii: "9") else { return fail() }
                let (scaled, overflow) = value.multipliedReportingOverflow(by: 10)
                let (sum, carry) = scaled.addingReportingOverflow(UInt(byte - UInt8(ascii: "0")))
                guard !overflow, !carry else { return fail() }
                value = sum
                digits += 1
            }
            guard digits > 0 else { return fail() }
            if rest.isEmpty { done = true } else { rest = rest.dropFirst() }
            return value
        }

        @inlinable
        mutating func fail() -> UInt? {
            done = true
            invalid = true
            return nil
        }
    }
}
