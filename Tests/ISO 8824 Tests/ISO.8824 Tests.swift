import ISO_8824
import Testing

@Suite
struct `ISO.8824 Tests` {
    @Test
    func `the family's namespace is named by its number`() {
        #expect("\(ISO.`8824`.self)" == "`8824`")
    }
}
