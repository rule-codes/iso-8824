import ISO_8824
import Testing

@Suite
struct `String+ISO.8824.1 Tests` {
    @Test
    func `a valid literal holds its text`() {
        let ia5: ISO.`8824`.`1`.IA5String = "a@b"
        let printable: ISO.`8824`.`1`.PrintableString = "a b"
        let visible: ISO.`8824`.`1`.VisibleString = "a*b"
        let utf8: ISO.`8824`.`1`.UTF8String = "a中"
        #expect([String(ia5), String(printable), String(visible), String(utf8)] == ["a@b", "a b", "a*b", "a中"])
    }

    @Test
    func `valid bytes replace the content`() {
        var ia5: ISO.`8824`.`1`.IA5String = "a"
        ia5.bytes = [0x7F]
        var printable: ISO.`8824`.`1`.PrintableString = "a"
        printable.bytes = [0x42]
        var visible: ISO.`8824`.`1`.VisibleString = "a"
        visible.bytes = [0x2A]
        var utf8: ISO.`8824`.`1`.UTF8String = "a"
        utf8.bytes = [0xC3, 0xA9]
        #expect([String(ia5), String(printable), String(visible), String(utf8)] == ["\u{7F}", "B", "*", "é"])
    }
}
