import Testing

@testable import ISO_8824

enum `ISO.8824.1.ObjectIdentifier Dot Tests` {}

extension `ISO.8824.1.ObjectIdentifier Dot Tests` {
    @Suite
    struct `Object identifier dot representation` {
        @Test(arguments: ["1.+2.3", "1.2.-0", "+1.2", "1.2.+3"])
        func `a signed arc is refused`(_ text: String) {
            #expect(throws: ISO.`8824`.`1`.Error.self) {
                try ISO.`8824`.`1`.ObjectIdentifier(dotRepresentation: text)
            }
        }

        @Test(arguments: ["1..2", "1.2.", ".1.2", ""])
        func `an empty arc is refused`(_ text: String) {
            #expect(throws: ISO.`8824`.`1`.Error.self) {
                try ISO.`8824`.`1`.ObjectIdentifier(dotRepresentation: text)
            }
        }

        @Test
        func `a well-formed identifier parses`() throws {
            _ = try ISO.`8824`.`1`.ObjectIdentifier(dotRepresentation: "1.2.840.113549.1.1.11")
        }
    }
}

extension `ISO.8824.1.ObjectIdentifier Dot Tests` {
    @Suite
    struct `Object identifier leading arcs` {
        @Test(arguments: [[UInt]([1, 50]), [0, 40], [1, 40], [3, 0], [3, 1, 2]])
        func `an out-of-range leading arc is refused`(_ elements: [UInt]) {
            #expect(throws: ISO.`8824`.`1`.Error.self) {
                try ISO.`8824`.`1`.ObjectIdentifier(elements: elements)
            }
        }

        @Test
        func `a second arc that overflows the first subidentifier is refused`() {
            #expect(throws: ISO.`8824`.`1`.Error.self) {
                try ISO.`8824`.`1`.ObjectIdentifier(elements: [2, UInt.max])
            }
        }

        @Test(arguments: ["0.39", "1.39.5", "2.10", "2.50", "2.999.3"])
        func `valid leading arcs round-trip`(_ text: String) throws {
            let identifier = try ISO.`8824`.`1`.ObjectIdentifier(dotRepresentation: text)
            #expect(identifier.description == text)
            let decoded = try ISO.`8824`.`1`.ObjectIdentifier(encodedForm: identifier.bytes)
            #expect(decoded.description == text)
        }
    }
}

extension `ISO.8824.1.ObjectIdentifier Dot Tests` {
    @Suite
    struct `Object identifier arcs and encoded form` {
        @Test(arguments: ["1", "2", "1.a", "1.2a"])
        func `fewer than two arcs or a non-digit arc is refused`(_ text: String) {
            #expect(throws: ISO.`8824`.`1`.Error.self) {
                try ISO.`8824`.`1`.ObjectIdentifier(dotRepresentation: text)
            }
        }

        @Test(arguments: [
            [UInt8](),
            [0x2A, 0x80, 0x01],
            [0x2A, 0x86],
            [0x2A, 0x81, 0x80, 0x80, 0x80, 0x80, 0x80, 0x80, 0x80, 0x80, 0x00],
        ])
        func `empty content, a leading zero byte, an open subidentifier or one too large for UInt is refused`(_ bytes: [UInt8]) {
            #expect(throws: ISO.`8824`.`1`.Error.self) {
                try ISO.`8824`.`1`.ObjectIdentifier(encodedForm: bytes[...])
            }
        }

        @Test
        func `an identifier prints in dot form`() throws {
            let identifier = try ISO.`8824`.`1`.ObjectIdentifier(encodedForm: [0x2A, 0x86, 0x48][...])
            #expect(identifier.description == "1.2.840")
        }

        @Test
        func `the literals and the encoded form give the same components`() throws {
            let dotted: ISO.`8824`.`1`.ObjectIdentifier = "2.999.840"
            let listed: ISO.`8824`.`1`.ObjectIdentifier = [2, 999, 840]
            #expect(dotted == listed)
            #expect(dotted.oidComponents == [2, 999, 840])
            #expect(try ISO.`8824`.`1`.ObjectIdentifier(encodedForm: dotted.bytes).oidComponents == [2, 999, 840])
        }
    }
}
