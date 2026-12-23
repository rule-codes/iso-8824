extension String {

    public init(_ utf8String: ISO.`8824`.`1`.UTF8String) {
        self = String(decoding: utf8String.bytes, as: UTF8.self)
    }

    public init(_ printableString: ISO.`8824`.`1`.PrintableString) {
        self = String(decoding: printableString.bytes, as: UTF8.self)
    }

    public init(_ visibleString: ISO.`8824`.`1`.VisibleString) {
        self = String(decoding: visibleString.bytes, as: UTF8.self)
    }

    public init(_ ia5String: ISO.`8824`.`1`.IA5String) {
        self = String(decoding: ia5String.bytes, as: UTF8.self)
    }
}
