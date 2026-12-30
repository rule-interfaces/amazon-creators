public import Amazon_Creators_Types

extension Amazon.Creators.Path {
    public struct Reports: Sendable {
        package let contract: AmazonCreatorsContracts.API
    }
}

extension Amazon.Creators.Path {
    public var reports: Amazon.Creators.Path.Reports { .init(contract: contract) }
}
