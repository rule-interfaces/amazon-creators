public import JSON

extension Amazon.Creators {
    public enum GetBrowseNodesResource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case browseNodesAncestor
        case browseNodesChildren
        case other(String)
    }
}

extension Amazon.Creators.GetBrowseNodesResource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "browseNodes.ancestor": .browseNodesAncestor
            case "browseNodes.children": .browseNodesChildren
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .browseNodesAncestor: "browseNodes.ancestor"
        case .browseNodesChildren: "browseNodes.children"
        case .other(let value): value
        }
    }
}
