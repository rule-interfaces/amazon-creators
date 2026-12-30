#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Creators
    import Amazon_Creators_HTTP_Client
    import Amazon_Login
    import Benchmark
    import Clock_Concurrency
    import HTTP
    import HTTP_Client
    import IETF_RFC_6749
    import IETF_RFC_9110
    import OAuth
    import Testing
    import Time

    extension Allocations {
        @Test
        func `A client that signs in`() throws {
            let wall = Clock.Wall(fixed: Time.Instant(secondsSinceUnixEpoch: 1_798_000_000))
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let login = Amazon.Login(
                in: .europe,
                as: try .init("client-invented"),
                secret: OAuth.Hidden(try .init("secret-invented")),
                over: network,
                wall: wall
            )
            let credential = login.credential(for: Amazon.Creators.scope)
            let marketplace = IETF.RFC.`9110`.Field.Value(unchecked: "www.amazon.de")
            Self.record("Amazon.Creators.client(by:marketplace:over:)", expected: 20) {
                Benchmark.consume(Amazon.Creators.client(by: credential, marketplace: marketplace, over: network))
            }
        }
    }
#endif
