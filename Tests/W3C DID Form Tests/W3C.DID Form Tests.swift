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
        }
    }
#endif
