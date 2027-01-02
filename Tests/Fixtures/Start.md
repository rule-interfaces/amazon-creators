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
