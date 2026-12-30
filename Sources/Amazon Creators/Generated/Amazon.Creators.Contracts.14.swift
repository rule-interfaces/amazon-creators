public import Amazon_Creators_Types

extension Amazon.Creators {
    public struct Path: Sendable {
        package let contract: AmazonCreatorsContracts.API

        public init(_ api: AmazonCreatorsContracts.API) { contract = api }
    }
}
