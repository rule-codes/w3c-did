import Testing
import W3C_DID

@Suite
struct `W3C.DID Tests` {

    @Test(arguments: ["did:plc:ewvi7nxzyoun6zhxrhs64oiz", "did:web:user.example.com", "did:m1::::val", "did:x:a%3Ab"])
    func `a DID is read and written as its text`(text: String) throws {
        #expect(try W3C.DID(text).description == text)
    }

    @Test(arguments: ["DID:plc:a", "did:PLC:a", "did:plc:", "did:plc:a:", "did:plc:a/b", "did:plc:a%3", "did:plc:a%zz", "did::a", "plc:a"])
    func `a text that is no DID is refused`(text: String) {
        #expect(throws: W3C.DID.Error.self) { try W3C.DID(text) }
    }

    @Test(arguments: [
        ("", W3C.DID.Error.scheme), ("plc:a", .scheme), ("did", .method), ("did:", .method), ("did::a", .method), ("did:plc", .identifier), ("did:plc:", .identifier),
    ])
    func `a refusal names the first part that is missing or wrong`(text: String, error: W3C.DID.Error) {
        #expect(throws: error) { try W3C.DID(text) }
    }

    @Test
    func `the method and the identifier are the parts of the DID`() throws {
        let did = try W3C.DID("did:web:example.com:user:alice")
        #expect(did.method == "web")
        #expect(did.identifier == "example.com:user:alice")
    }

    @Test
    func `a long DID is read, for the standard states no longest one`() throws {
        let text = "did:plc:" + String(repeating: "a", count: 2040)
        #expect(try W3C.DID(text).description == text)
    }
}
