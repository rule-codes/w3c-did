#if JSON
    import JSON
    import Testing
    import W3C_DID
    import W3C_DID_JSON

    @Suite
    struct `W3C.DID JSON Tests` {

        @Test
        func `a DID is a JSON string`() throws {
            let did = try W3C.DID.coder.parse(json: .string("did:plc:abc"))
            #expect(did.description == "did:plc:abc")
            #expect(try W3C.DID.serialize(did).value.string == "did:plc:abc")
        }

        @Test
        func `a string that is no DID is refused`() {
            #expect(throws: JSON.Error.self) { try W3C.DID.coder.parse(json: .string("abc")) }
        }
    }
#endif
