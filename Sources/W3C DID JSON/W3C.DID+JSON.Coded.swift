#if JSON
    public import Coder
    public import JSON
    public import W3C_DID

    extension W3C.DID: JSON.Coded {

        @usableFromInline
        internal static func validated(_ text: consuming String) throws(JSON.Error) -> W3C.DID {
            do throws(W3C.DID.Error) {
                return try W3C.DID(copy text)
            } catch {
                throw .typeMismatch(expected: "DID", got: "\"\(text)\"")
            }
        }

        @usableFromInline
        internal static func text(_ value: borrowing W3C.DID) throws(JSON.Error) -> String {
            value.description
        }

        @inlinable
        public static var coder: Map<String, W3C.DID, JSON.Error>.Coder<JSON.String> {
            Map.Coder(upstream: JSON.String(), forward: validated, backward: text)
        }
    }
#endif
