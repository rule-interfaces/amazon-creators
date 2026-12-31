import Amazon_Creators
import Amazon_Creators_Test_Support
import Byte
import GS1_General_Specifications_Standard
import HTTP
import HTTP_Router
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `Amazon.Creators.API Tests` {}

extension `Amazon.Creators.API Tests` {
    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> Amazon.Creators.Path {
        Amazon.Creators.Path(
            Amazon.Creators.API(sending: { _ in HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:))) })
        )
    }

    static let item = #"""
        {"itemsResult":{"items":[{"asin":"B00EXAMPLE","itemInfo":{"externalIds":{"eans":{"displayValues":["4006381333931","12"],"label":"EAN","locale":"en_US"},"isbns":{"displayValues":["9780306406157"]},"upcs":{"displayValues":["036000291452"]}}},"offersV2":{"listings":[{"price":{"money":{"amount":19.99,"currency":"EUR","displayAmount":"19,99 €"}},"violatesMAP":false}]}}]}}
        """#

    @Test
    func `searching is a POST with the affiliate's tag in the body`() throws {
        let call = Amazon.Creators.API.Call.catalog(.v1(.searchItems(.init(partnerTag: "invented-20", keywords: "kettle"))))
        let request = try Amazon.Creators.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/catalog/v1/searchItems")
        #expect(
            Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                == #"{"partnerTag":"invented-20","keywords":"kettle"}"#
        )
        #expect(try Amazon.Creators.API.Laws.reads(call))
    }

    @Test
    func `the barcodes of an item are GTINs and keep the text as sent`() async throws {
        let reply = try await Self.answering(.ok, Self.item).catalog.v1.getItems(partnerTag: "invented-20", itemIds: ["B00EXAMPLE"])
        let item = try #require(reply.itemsResult?.items?.first)
        let identifiers = try #require(item.itemInfo?.externalIds)

        let eans = try #require(identifiers.eans?.displayValues)
        #expect(eans.map(\.text) == ["4006381333931", "12"])
        #expect(eans.first?.value != nil)
        #expect(eans.last?.value == nil)
        #expect(identifiers.isbns?.displayValues?.first?.value != nil)
        #expect(identifiers.upcs?.displayValues?.first?.value != nil)
    }

    @Test
    func `a price is a decimal number, not a binary fraction`() async throws {
        let reply = try await Self.answering(.ok, Self.item).catalog.v1.getItems(partnerTag: "invented-20", itemIds: ["B00EXAMPLE"])
        let money = try #require(reply.itemsResult?.items?.first?.offersV2?.listings?.first?.price?.money)

        #expect(money.amount?.text == "19.99")
        #expect(money.currency == "EUR")
    }

    @Test
    func `a written reply is read back with the same fields`() async throws {
        let reply = try await Self.answering(.ok, Self.item).catalog.v1.getItems(partnerTag: "invented-20", itemIds: ["B00EXAMPLE"])
        var written: [UInt8] = []
        try Amazon.Creators.GetItemsResponseContent.coder.serialize(reply, into: &written)

        #expect(Fixture.same(try Fixture.json(Swift::String(decoding: written, as: UTF8.self)), try Fixture.json(Self.item)))
    }

    @Test
    func `the two calls without a request are a POST without a body`() async throws {
        let feeds = try await Self.answering(.ok, #"{"feeds":[{"feedName":"a.gz","size":2,"md5":"0","lastUpdated":"2026-12-30","feedType":"DEALS_FEEDS"}]}"#)
            .catalog.v1.listFeeds()
        #expect(feeds.feeds?.first?.feedType == .dealsFeeds)

        let request = try Amazon.Creators.API.router.request(for: .reports(.v1(.listReports(.init()))))
        #expect(request.method == .post)
        #expect(request.target.reference == "/reports/v1/listReports")
        #expect(request.content?.isEmpty != false)
    }

    @Test
    func `a refusal gives the status, the reason and the fields`() async throws {
        let body = #"{"type":"ValidationException","message":"Invalid input","reason":"FieldValidationFailed","fieldList":[{"name":"partnerTag","message":"missing"}]}"#
        let explanation = Amazon.Creators.Failure.Explanation(
            type: "ValidationException",
            message: "Invalid input",
            reason: "FieldValidationFailed",
            fieldList: [.init(name: "partnerTag", message: "missing")]
        )

        await #expect(throws: Amazon.Creators.Failure.refused(.badRequest, explanation)) {
            try await Self.answering(.badRequest, body).catalog.v1.getItems(partnerTag: "invented-20", itemIds: ["B00EXAMPLE"])
        }
    }

    @Test
    func `a refusal reads the resource and the quota under Amazon's names`() async throws {
        let body = #"{"message":"No","resourceId":"feed-1","resourceType":"Feed","serviceCode":"creators","quotaCode":"calls"}"#
        let explanation = Amazon.Creators.Failure.Explanation(message: "No", resource: "feed-1", kind: "Feed", service: "creators", quota: "calls")

        await #expect(throws: Amazon.Creators.Failure.refused(.notFound, explanation)) {
            try await Self.answering(.notFound, body).catalog.v1.listFeeds()
        }
    }

    @Test
    func `a refusal without a readable body still gives the status`() async throws {
        await #expect(throws: Amazon.Creators.Failure.refused(.init(429), .init())) {
            try await Self.answering(.init(429), "slow down").catalog.v1.listFeeds()
        }
    }
}
