import ISO_8824
import Testing

@Suite
struct `ISO.8824.1.Identifier Tests` {
    @Test
    func `each type has the universal tag number that X.680 assigns it`() {
        let numbers: [(ISO.`8824`.`1`.Identifier, UInt)] = [
            (ISO.`8824`.`1`.Integer.defaultIdentifier, 2),
            (ISO.`8824`.`1`.BitString.defaultIdentifier, 3),
            (ISO.`8824`.`1`.OctetString.defaultIdentifier, 4),
            (type(of: ISO.`8824`.`1`.Null()).defaultIdentifier, 5),
            (ISO.`8824`.`1`.ObjectIdentifier.defaultIdentifier, 6),
            (ISO.`8824`.`1`.UTF8String.defaultIdentifier, 12),
            (ISO.`8824`.`1`.PrintableString.defaultIdentifier, 19),
            (ISO.`8824`.`1`.TeletexString.defaultIdentifier, 20),
            (ISO.`8824`.`1`.IA5String.defaultIdentifier, 22),
            (ISO.`8824`.`1`.UTCTime.defaultIdentifier, 23),
            (ISO.`8824`.`1`.GeneralizedTime.defaultIdentifier, 24),
            (ISO.`8824`.`1`.VisibleString.defaultIdentifier, 26),
            (ISO.`8824`.`1`.UniversalString.defaultIdentifier, 28),
            (ISO.`8824`.`1`.BMPString.defaultIdentifier, 30),
        ]
        for (identifier, number) in numbers {
            #expect(identifier == ISO.`8824`.`1`.Identifier(tagWithNumber: number, tagClass: .universal))
        }
    }

    @Test
    func `the identifiers without a type of their own have the tag numbers of X.680`() {
        let numbers: [(ISO.`8824`.`1`.Identifier, UInt)] = [
            (.boolean, 1), (.enumerated, 10), (.sequence, 16), (.set, 17), (.numericString, 18),
            (.videotexString, 21), (.graphicString, 25), (.generalString, 27),
        ]
        for (identifier, number) in numbers {
            #expect(identifier == ISO.`8824`.`1`.Identifier(tagWithNumber: number, tagClass: .universal))
        }
    }

    @Test
    func `an identifier prints its tag number and class`() {
        let classes: [(ISO.`8824`.`1`.Identifier.Class, String)] = [
            (.universal, "universal"), (.application, "application"), (.contextSpecific, "contextSpecific"), (.private, "private"),
        ]
        for (tagClass, name) in classes {
            let identifier = ISO.`8824`.`1`.Identifier(tagWithNumber: 31, tagClass: tagClass)
            #expect(identifier.description == "ISO.8824.Identifier(tagNumber: 31, tagClass: \(name))")
        }
    }
}
