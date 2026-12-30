#if HTTPClient
    import Amazon_Creators
    import Amazon_Creators_HTTP_Client
    import Amazon_Login
    import Byte
    import Clock_Concurrency
    import HTTP
    import HTTP_Client
    import HTTP_Router
    import IETF_RFC_6749
    import IETF_RFC_9110
    import OAuth
    import Synchronization
    import Testing
    import Time

    @Suite struct `Amazon.Creators.client Tests` {}

    extension `Amazon.Creators.client Tests` {
        static func body(_ request: IETF.RFC.`9110`.Message.Request<[Byte]>) -> Swift.String {
            Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
        }

        static func field(_ name: Swift.String, of request: IETF.RFC.`9110`.Message.Request<[Byte]>) -> [Swift.String] {
            request.headers[.init(unchecked: name)].map { "\($0)" }
        }

        @Test
        func `the version of a credential says the region that signs in`() {
            #expect(Amazon.Creators.Version.allCases.map(\.rawValue) == ["3.1", "3.2", "3.3"])
            #expect(Amazon.Creators.Version.allCases.map(\.region) == [.america, .europe, .east])
        }

        @Test
        func `a call signs in with the scope of the API and sends a whole request`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[IETF.RFC.`9110`.Message.Request<[Byte]>]>([])
            let network = HTTP.Client.answered { request in
                let count = asked.withLock { requests in
                    requests.append(request)
                    return requests.count
                }
                let text = count == 1 ? #"{"access_token":"token-invented","token_type":"bearer","expires_in":3600}"# : "{}"
                return IETF.RFC.`9110`.Message.Response(status: .ok, content: text.utf8.map(Byte.init(bitPattern:)))
            }
            let login = Amazon.Login(
                in: Amazon.Creators.Version.europe.region,
                as: try IETF.RFC.`6749`.Client.Identifier("client-invented"),
                secret: OAuth.Hidden(try IETF.RFC.`6749`.Client.Secret("secret-invented")),
                over: network,
                wall: Clock.Wall(fixed: Time.Instant(secondsSinceUnixEpoch: 1_800_000_000))
            )
            let client = Amazon.Creators.client(
                by: login.credential(for: Amazon.Creators.scope),
                marketplace: try .init("www.amazon.de"),
                over: network
            )
            let amazon = Amazon.Creators.Path(Amazon.Creators.API(over: client))

            _ = try await amazon.catalog.v1.getItems(partnerTag: "invented-21", itemIds: ["B00EXAMPLE"])

            let requests = asked.withLock { $0 }
            #expect(requests.count == 2)
            let token = try #require(requests.first)
            #expect(token.target == .resource(Amazon.Login.Region.europe.service))
            #expect(Self.body(token).contains("grant_type=client_credentials"))
            #expect(Self.body(token).contains("scope=creatorsapi%3A%3Adefault"))
            let call = try #require(requests.last)
            #expect(call.method == .post)
            #expect(call.target == .resource(.init(unchecked: "https://creatorsapi.amazon/catalog/v1/getItems")))
            #expect(Self.field("authorization", of: call) == ["Bearer token-invented"])
            #expect(Self.field("x-marketplace", of: call) == ["www.amazon.de"])
            #expect(Self.field("accept", of: call) == ["application/json"])
            #expect(Self.field("content-type", of: call) == ["application/json"])
            #expect(Self.body(call) == #"{"partnerTag":"invented-21","itemIds":["B00EXAMPLE"]}"#)
        }
    }
#endif
