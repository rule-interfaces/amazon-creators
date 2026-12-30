#if HTTPClient
    public import Amazon
    public import Amazon_Creators
    public import IETF_RFC_6749

    extension Amazon.Creators {
        public static let scope: IETF.RFC.`6749`.Scope = {
            do {
                return try IETF.RFC.`6749`.Scope("creatorsapi::default")
            } catch {
                preconditionFailure("the scope of the Creators API is one token of RFC 6749")
            }
        }()
    }
#endif
