extension ISO.`8824`.`1` {

    public struct Null: Hashable, Sendable {

        @inlinable
        public init() {}
    }
}

extension ISO.`8824`.`1`.Null {

    @inlinable
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .null
    }
}
