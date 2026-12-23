import ISO_8824
import Testing

@Suite
struct `ISO.8824.1.Integer.Representable Tests` {
    @Test
    func `a slice of bytes is an unsigned integer that gives its bytes unchanged`() {
        let slice: ArraySlice<UInt8> = [0x00, 0x80, 0x01]
        #expect(ArraySlice<UInt8>.isSigned == false)
        #expect(slice.withBigEndianIntegerBytes { Array($0) } == [0x00, 0x80, 0x01])
    }
}
