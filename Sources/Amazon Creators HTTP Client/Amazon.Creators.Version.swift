#if HTTPClient
    public import Amazon
    public import Amazon_Creators
    public import Amazon_Login

    extension Amazon.Creators {
        @frozen public enum Version: String, Sendable, Hashable, CaseIterable {
            case northAmerica = "3.1"
            case europe = "3.2"
            case farEast = "3.3"
        }
    }

    extension Amazon.Creators.Version {
        public var region: Amazon.Login.Region {
            switch self {
            case .northAmerica: .america
            case .europe: .europe
            case .farEast: .east
            }
        }
    }
#endif
