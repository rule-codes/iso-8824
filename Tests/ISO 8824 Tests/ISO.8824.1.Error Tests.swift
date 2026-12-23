import ISO_8824
import Testing

enum `ISO.8824.1.Error Tests` {}

extension `ISO.8824.1.Error Tests` {
    @Suite
    struct Test {}
}

extension `ISO.8824.1.Error Tests`.Test {
    @Test
    func `two errors are equal when their codes are equal`() {
        let first = ISO.`8824`.`1`.Error.invalidASN1Object(reason: "one", file: "a.swift", line: 1)
        let second = ISO.`8824`.`1`.Error.invalidASN1Object(reason: "two", file: "b.swift", line: 2)
        #expect(first == second)
        #expect(first.hashValue == second.hashValue)
        #expect(first != ISO.`8824`.`1`.Error.truncatedASN1Field(file: "a.swift", line: 1))
    }

    @Test
    func `an error prints its code, its reason or identifier, and where it was made`() {
        typealias Error = ISO.`8824`.`1`.Error
        let printed = [
            Error.unexpectedFieldType(.null, file: "a.swift", line: 1),
            Error.invalidASN1Object(reason: "why", file: "a.swift", line: 2),
            Error.invalidASN1IntegerEncoding(reason: "why", file: "a.swift", line: 3),
            Error.truncatedASN1Field(file: "a.swift", line: 4),
            Error.unsupportedFieldLength(reason: "why", file: "a.swift", line: 5),
            Error.invalidStringRepresentation(reason: "why", file: "a.swift", line: 6),
            Error.tooFewOIDComponents(reason: "why", file: "a.swift", line: 7),
        ].map(\.description)
        #expect(
            printed == [
                "ISO.8824.Error.unexpectedFieldType: ISO.8824.Identifier(tagNumber: 5, tagClass: universal) a.swift:1",
                "ISO.8824.Error.invalidASN1Object: why a.swift:2",
                "ISO.8824.Error.invalidASN1IntegerEncoding: why a.swift:3",
                "ISO.8824.Error.truncatedASN1Field:  a.swift:4",
                "ISO.8824.Error.unsupportedFieldLength: why a.swift:5",
                "ISO.8824.Error.invalidStringRepresentation: why a.swift:6",
                "ISO.8824.Error.tooFewOIDComponents: why a.swift:7",
            ]
        )
    }
}
