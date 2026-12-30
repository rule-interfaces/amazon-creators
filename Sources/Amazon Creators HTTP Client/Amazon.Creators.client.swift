#if HTTPClient
    public import Amazon
    public import Amazon_Creators
    public import HTTP
    public import HTTP_Client
    import IETF_RFC_3986
    public import IETF_RFC_9110
    public import OAuth

    extension Amazon.Creators {
        public static func client<Store>(
            by credential: OAuth.Credential<Store>,
            marketplace: IETF.RFC.`9110`.Field.Value,
            over client: HTTP.Client
        ) -> HTTP.Client {
            client
                .authorized(by: credential)
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "x-marketplace"), value: marketplace))
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "Accept"), value: .init(unchecked: "application/json")))
                .origin(IETF.RFC.`3986`.URI(unchecked: "https://creatorsapi.amazon"))
        }
    }
#endif
