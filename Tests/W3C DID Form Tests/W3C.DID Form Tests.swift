#if Form
    import Form
    import Testing
    import W3C_DID
    import W3C_DID_Form

    @Suite
    struct `W3C.DID Form Tests` {

        @Test
        func `a DID is a form value`() throws {
            var node = Form.Node.value("did:plc:abc")
            let did = try W3C.DID.fields.parse(&node)
            #expect(did.description == "did:plc:abc")
            var written = Form.Node.empty
            try W3C.DID.fields.serialize(did, into: &written)
            #expect(written == .value("did:plc:abc"))
        }

        @Test
        func `a form value that is no DID is refused with its text`() {
            var node = Form.Node.value("plc:abc")
            #expect(throws: Form.Error.invalid(path: [], value: "plc:abc", expected: "DID")) { try W3C.DID.fields.parse(&node) }
        }
    }
#endif
