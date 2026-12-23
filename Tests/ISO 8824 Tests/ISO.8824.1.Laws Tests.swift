import ISO_8824
import ISO_8824_Test_Support
import Testing

enum `ISO.8824.1.Laws Tests` {}

extension `ISO.8824.1.Laws Tests` {
    @Suite
    struct Test {}
}

extension `ISO.8824.1.Laws Tests`.Test {
    @Test
    func `every integer conformer rebuilds from its big-endian bytes`() {
        for value: Int8 in [0, 1, -1, .min, .max] {
            #expect(ISO.`8824`.`1`.Laws.bigEndianBytes(rebuild: value))
        }
        for value: UInt8 in [0, 1, 0x80, .max] {
            #expect(ISO.`8824`.`1`.Laws.bigEndianBytes(rebuild: value))
        }
        for value: Int16 in [0, 255, 256, -256, .min, .max] {
            #expect(ISO.`8824`.`1`.Laws.bigEndianBytes(rebuild: value))
        }
        for value: UInt16 in [0, 255, 256, .max] {
            #expect(ISO.`8824`.`1`.Laws.bigEndianBytes(rebuild: value))
        }
        for value: Int32 in [0, 1 << 24, -(1 << 24), .min, .max] {
            #expect(ISO.`8824`.`1`.Laws.bigEndianBytes(rebuild: value))
        }
        for value: UInt32 in [0, 1 << 24, .max] {
            #expect(ISO.`8824`.`1`.Laws.bigEndianBytes(rebuild: value))
        }
        for value: Int64 in [0, 1 << 40, -(1 << 40), .min, .max] {
            #expect(ISO.`8824`.`1`.Laws.bigEndianBytes(rebuild: value))
        }
        for value: UInt64 in [0, 1 << 40, .max] {
            #expect(ISO.`8824`.`1`.Laws.bigEndianBytes(rebuild: value))
        }
        for value: Int in [0, 1, -1, .min, .max] {
            #expect(ISO.`8824`.`1`.Laws.bigEndianBytes(rebuild: value))
        }
        for value: UInt in [0, 1, .max] {
            #expect(ISO.`8824`.`1`.Laws.bigEndianBytes(rebuild: value))
        }
    }
}
