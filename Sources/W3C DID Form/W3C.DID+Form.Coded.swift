#if Form
    public import Coder
    public import Form
    public import W3C_DID

    extension W3C.DID: Form.Coded {

        @inlinable
        public static var fields: Map<String, W3C.DID, Form.Error>.Coder<Form.Scalar<String>> {
            Form.Scalar<String>()
                .map(
                    to: { text throws(Form.Error) in
                        do throws(W3C.DID.Error) {
                            return try W3C.DID(text)
                        } catch {
                            throw .invalid(path: [], value: text, expected: "DID")
                        }
                    },
                    from: { $0.description }
                )
        }
    }
#endif
