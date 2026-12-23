import ISO_8824
import ISO_8824_Test_Support
import Testing

@Suite
struct `ISO.8824.1 Tests` {
    @Test
    func `the old paths name the types of part 1`() {
        #expect(ISO.`8824`.Identifier.self == ISO.`8824`.`1`.Identifier.self)
        #expect(ISO.`8824`.ObjectIdentifier.self == ISO.`8824`.`1`.ObjectIdentifier.self)
        #expect(ISO.`8824`.Error.Code.self == ISO.`8824`.`1`.Error.Code.self)
        #expect(ISO.`8824`.Integer.Bytes<Int>.self == ISO.`8824`.`1`.Integer.Bytes<Int>.self)
        #expect(ISO.`8824`.Laws.self == ISO.`8824`.`1`.Laws.self)
    }
}
