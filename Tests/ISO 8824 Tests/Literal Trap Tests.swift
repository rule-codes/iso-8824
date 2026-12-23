import ISO_8824
import Testing

enum `Literal Trap Tests` {}

extension `Literal Trap Tests` {
    @Suite
    struct `Invalid literals and assignments trap` {
        @Test(.timeLimit(.minutes(1)))
        func `an invalid object identifier literal traps`() async {
            await #expect(processExitsWith: .failure) {
                let identifier: ISO.`8824`.`1`.ObjectIdentifier = "1"
                print(identifier)
            }
            await #expect(processExitsWith: .failure) {
                let identifier: ISO.`8824`.`1`.ObjectIdentifier = [1]
                print(identifier)
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `an invalid string literal traps`() async {
            await #expect(processExitsWith: .failure) {
                let string: ISO.`8824`.`1`.PrintableString = "*"
                print(string.bytes.count)
            }
            await #expect(processExitsWith: .failure) {
                let string: ISO.`8824`.`1`.VisibleString = "\u{7F}"
                print(string.bytes.count)
            }
            await #expect(processExitsWith: .failure) {
                let string: ISO.`8824`.`1`.IA5String = "é"
                print(string.bytes.count)
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `a BMP string literal outside the Basic Multilingual Plane traps`() async {
            await #expect(processExitsWith: .failure) {
                let string: ISO.`8824`.`1`.BMPString = "😀"
                print(string.bytes.count)
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `assigning invalid bytes to a checked string traps`() async {
            await #expect(processExitsWith: .failure) {
                var string: ISO.`8824`.`1`.PrintableString = "a"
                string.bytes = [UInt8(ascii: "*")]
                print(string.bytes.count)
            }
            await #expect(processExitsWith: .failure) {
                var string: ISO.`8824`.`1`.VisibleString = "a"
                string.bytes = [0x7F]
                print(string.bytes.count)
            }
            await #expect(processExitsWith: .failure) {
                var string: ISO.`8824`.`1`.IA5String = "a"
                string.bytes = [0x80]
                print(string.bytes.count)
            }
        }
    }
}
