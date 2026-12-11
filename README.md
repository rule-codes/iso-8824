# iso-8824

Use this package when you need ASN.1 values that are valid by construction, such as object identifiers, times and the restricted character strings, without tying them to an encoding.

Class: standard.

## Products

- `ISO 8824` (library)
- `ISO 8824 Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### ISO_8824

- `ISO.8824` (enum)
- `ISO.8824.BMPString` (struct)
- `ISO.8824.BitString` (struct)
- `ISO.8824.Error` (struct)
- `ISO.8824.Error.Code` (struct)
- `ISO.8824.GeneralizedTime` (struct)
- `ISO.8824.IA5String` (struct)
- `ISO.8824.Identifier` (struct)
- `ISO.8824.Identifier.Class` (enum)
- `ISO.8824.Integer` (enum)
- `ISO.8824.Integer.Bytes` (struct)
- `ISO.8824.Integer.Bytes.Index` (struct)
- `ISO.8824.Integer.Bytes.Index.Stride` (typealias)
- `ISO.8824.Integer.Representable` (protocol)
- `ISO.8824.Null` (struct)
- `ISO.8824.ObjectIdentifier` (struct)
- `ISO.8824.ObjectIdentifier.AlgorithmIdentifier` (enum)
- `ISO.8824.ObjectIdentifier.NameAttributes` (enum)
- `ISO.8824.ObjectIdentifier.NamedCurves` (enum)
- `ISO.8824.ObjectIdentifier.OCSP` (enum)
- `ISO.8824.OctetString` (struct)
- `ISO.8824.PrintableString` (struct)
- `ISO.8824.TeletexString` (struct)
- `ISO.8824.UTCTime` (struct)
- `ISO.8824.UTF8String` (struct)
- `ISO.8824.UniversalString` (struct)
- `ISO.8824.VisibleString` (struct)

## Laws

- ``ISO.`8824`.Laws.bigEndianBytes(rebuild:)``
