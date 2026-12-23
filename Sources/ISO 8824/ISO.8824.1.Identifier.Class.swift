extension ISO.`8824`.`1`.Identifier {

    public enum Class: Hashable, Sendable {
        case universal
        case application
        case contextSpecific
        case `private`
    }
}
