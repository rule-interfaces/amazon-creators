#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Creators
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonCreatorsContracts.API.Catalog.V1.GetBrowseNodes.Run.route", expected: 2) { Benchmark.consume(AmazonCreatorsContracts.API.Catalog.V1.GetBrowseNodes.Run.route) }
            Self.record("AmazonCreatorsContracts.API.Catalog.V1.GetFeed.Run.route", expected: 2) { Benchmark.consume(AmazonCreatorsContracts.API.Catalog.V1.GetFeed.Run.route) }
            Self.record("AmazonCreatorsContracts.API.Catalog.V1.GetItems.Run.route", expected: 2) { Benchmark.consume(AmazonCreatorsContracts.API.Catalog.V1.GetItems.Run.route) }
            Self.record("AmazonCreatorsContracts.API.Catalog.V1.GetVariations.Run.route", expected: 2) { Benchmark.consume(AmazonCreatorsContracts.API.Catalog.V1.GetVariations.Run.route) }
            Self.record("AmazonCreatorsContracts.API.Catalog.V1.ListFeeds.Run.route", expected: 2) { Benchmark.consume(AmazonCreatorsContracts.API.Catalog.V1.ListFeeds.Run.route) }
            Self.record("AmazonCreatorsContracts.API.Catalog.V1.SearchItems.Run.route", expected: 2) { Benchmark.consume(AmazonCreatorsContracts.API.Catalog.V1.SearchItems.Run.route) }
            Self.record("AmazonCreatorsContracts.API.Reports.V1.GetReport.Run.route", expected: 2) { Benchmark.consume(AmazonCreatorsContracts.API.Reports.V1.GetReport.Run.route) }
            Self.record("AmazonCreatorsContracts.API.Reports.V1.ListReports.Run.route", expected: 2) { Benchmark.consume(AmazonCreatorsContracts.API.Reports.V1.ListReports.Run.route) }
        }
    }
#endif
