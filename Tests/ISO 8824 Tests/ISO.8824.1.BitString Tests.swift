import ISO_8824
import Testing

enum `ISO.8824.1.BitString Tests` {}

extension `ISO.8824.1.BitString Tests` {
    @Suite
    struct Test {}
}

extension `ISO.8824.1.BitString Tests`.Test {
    @Test
    func `padding is 0 to 7 bits`() throws {
        _ = try ISO.`8824`.`1`.BitString(bytes: [0x80], paddingBits: 7)
        #expect(throws: ISO.`8824`.`1`.Error.self) { try ISO.`8824`.`1`.BitString(bytes: [0x00], paddingBits: 8) }
    }

    @Test
    func `no bytes have no padding`() throws {
        _ = try ISO.`8824`.`1`.BitString(bytes: [], paddingBits: 0)
        #expect(throws: ISO.`8824`.`1`.Error.self) { try ISO.`8824`.`1`.BitString(bytes: [], paddingBits: 1) }
    }

    @Test
    func `the padding bits of the last byte are zero`() throws {
        _ = try ISO.`8824`.`1`.BitString(bytes: [0xFF, 0xF0], paddingBits: 4)
        #expect(throws: ISO.`8824`.`1`.Error.self) { try ISO.`8824`.`1`.BitString(bytes: [0xFF, 0xF8], paddingBits: 4) }
    }
}
