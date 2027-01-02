# amazon-creators

An unofficial interface for the Amazon API. Not affiliated with or endorsed by Amazon.

Amazon's Creators API as Swift contracts and types. Independent of Amazon.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-creators", branch: "main")`
- `.product(name: "Amazon Creators", package: "amazon-creators")`
- `.product(name: "Amazon Creators HTTP Client", package: "amazon-creators")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon Creators Test Support", package: "amazon-creators")`

## Start

**Money.** No call of this API spends or moves money.

**Before you use it.** These are facts read on 27 December 2026. Check them with Amazon.

- Access needs an accepted account in Amazon's affiliate programme with at least 10 qualifying sales in the past 30 days, and lapses after 30 days without them. Feeds need Amazon's written approval.
- The limits begin at 1 request a second and 8,640 a day for 30 days, and then follow the revenue, up to 10 a second.
- Data on products may be kept 24 hours, links to images 24 hours, and the images themselves not at all.
- Use in a mobile app needs approval, except as Amazon's own policy for mobile allows. Use for machine learning is not allowed.
- No sandbox was found.

```swift
let login = Amazon.Login(in: Amazon.Creators.Version.europe.region, as: identifier, secret: secret, over: client, wall: wall)
let http = Amazon.Creators.client(by: login.credential(for: Amazon.Creators.scope), marketplace: try .init("www.amazon.de"), over: client)
let amazon = Amazon.Creators.Path(Amazon.Creators.API(over: http))
let reply = try await amazon.catalog.v1.getItems(partnerTag: tag, itemIds: ["B00EXAMPLE"])
```

The client sends `x-marketplace` on each call. The affiliate's own tag, `partnerTag`, is an argument of the calls that take it. The barcodes of an item (`externalIds.eans`, `isbns`, `upcs`) are `GS1.GeneralSpecificationsStandard.GTIN` values that keep the text as sent; an ASIN is not a barcode and stays text.

## Products

- `Amazon Creators` (library)
- `Amazon Creators HTTP Client` (library)
- `Amazon Creators Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `AmazonCreatorsContracts.API.Catalog.V1.GetBrowseNodes`

- `callAsFunction(_:)`: `POST /catalog/v1/getBrowseNodes`

### `AmazonCreatorsContracts.API.Catalog.V1.GetFeed`

- `callAsFunction(_:)`: `POST /catalog/v1/getFeed`

### `AmazonCreatorsContracts.API.Catalog.V1.GetItems`

- `callAsFunction(_:)`: `POST /catalog/v1/getItems`

### `AmazonCreatorsContracts.API.Catalog.V1.GetVariations`

- `callAsFunction(_:)`: `POST /catalog/v1/getVariations`

### `AmazonCreatorsContracts.API.Catalog.V1.ListFeeds`

- `callAsFunction()`: `POST /catalog/v1/listFeeds`

### `AmazonCreatorsContracts.API.Catalog.V1.SearchItems`

- `callAsFunction(_:)`: `POST /catalog/v1/searchItems`

### `AmazonCreatorsContracts.API.Reports.V1.GetReport`

- `callAsFunction(_:)`: `POST /reports/v1/getReport`

### `AmazonCreatorsContracts.API.Reports.V1.ListReports`

- `callAsFunction()`: `POST /reports/v1/listReports`

## Laws

- `Amazon.Creators.API.Laws.reads(_:)`

## Left out

- Credentials of versions 2.1 to 2.3, which sign in at Amazon Cognito with another scope. Only versions 3.1 (North America), 3.2 (Europe) and 3.3 (Far East), which sign in with Login with Amazon, are served.
- Downloading what `getFeed` and `getReport` point to: each call gives the address as text.
- Keeping within Amazon's limits, waiting and trying again.
- Anything the SDK does not hold.

## Notice

**Whose the description is.** Amazon publishes no description of this API. `Tests/Fixtures/openapi.json` was written from the typed models of Amazon's Python SDK for the Creators API, version 1.3.0 of 21 August 2026, and from nothing else. The SDK is Amazon's under Apache 2.0 and stands unchanged in `Tests/Fixtures/creatorsapi-python-sdk`, with its [LICENSE.txt](Tests/Fixtures/creatorsapi-python-sdk/LICENSE.txt) and [NOTICE.txt](Tests/Fixtures/creatorsapi-python-sdk/NOTICE.txt); the description and the code generated from it are made from it. A test compares the operations and the names of the fields with it. `Tests/Fixtures/profile.json` says how the Swift is written from the description: `swift run --traits Generator "Amazon Creators Generator" generate`. Our licences cover only what we add. This package is independent of Amazon: Amazon neither makes nor endorses it.
