import ISO_8824
import Testing

enum `Unchecked Strings Tests` {}

extension `Unchecked Strings Tests` {
    @Suite
    struct `Strings without checks` {
        static let bytes: ArraySlice<UInt8> = [0x00, 0xFF, 0xD8, 0x80, 0x7F]

        @Test
        func `teletex, universal, BMP and octet strings take any bytes`() {
            #expect(ISO.`8824`.`1`.TeletexString(contentBytes: Self.bytes).bytes == Self.bytes)
            #expect(ISO.`8824`.`1`.UniversalString(contentBytes: Self.bytes).bytes == Self.bytes)
            #expect(ISO.`8824`.`1`.BMPString(contentBytes: Self.bytes).bytes == Self.bytes)
            #expect(ISO.`8824`.`1`.OctetString(contentBytes: Self.bytes).bytes == Self.bytes)
        }
    }
}
