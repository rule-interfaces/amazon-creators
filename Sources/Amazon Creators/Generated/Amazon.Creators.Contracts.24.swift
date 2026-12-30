public import Amazon_Creators_Types

extension Amazon.Creators.Path.Reports {
    public struct V1: Sendable {
        package let contract: AmazonCreatorsContracts.API
    }
}

extension Amazon.Creators.Path.Reports {
    public var v1: Amazon.Creators.Path.Reports.V1 { .init(contract: contract) }
}
