public import Amazon_Creators_Types

extension Amazon.Creators.Path.Catalog {
    public struct V1: Sendable {
        package let contract: AmazonCreatorsContracts.API
    }
}

extension Amazon.Creators.Path.Catalog {
    public var v1: Amazon.Creators.Path.Catalog.V1 { .init(contract: contract) }
}
