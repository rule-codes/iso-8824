import ISO_8824
import Testing

enum `ISO.8824.Error Tests` {}

extension `ISO.8824.Error Tests` {
    @Suite
    struct Test {}
}

extension `ISO.8824.Error Tests`.Test {
    @Test
    func `two errors are equal when their codes are equal`() {
        let first = ISO.`8824`.Error.invalidASN1Object(reason: "one", file: "a.swift", line: 1)
        let second = ISO.`8824`.Error.invalidASN1Object(reason: "two", file: "b.swift", line: 2)
        #expect(first == second)
        #expect(first.hashValue == second.hashValue)
        #expect(first != ISO.`8824`.Error.truncatedASN1Field(file: "a.swift", line: 1))
    }
}
