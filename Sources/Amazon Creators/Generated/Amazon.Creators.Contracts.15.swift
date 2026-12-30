public import Amazon_Creators_Types

extension Amazon.Creators.Path {
    public struct Catalog: Sendable {
        package let contract: AmazonCreatorsContracts.API
    }
}

extension Amazon.Creators.Path {
    public var catalog: Amazon.Creators.Path.Catalog { .init(contract: contract) }
}
