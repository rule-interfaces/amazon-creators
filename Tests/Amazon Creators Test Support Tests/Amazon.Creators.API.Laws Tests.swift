import Amazon_Creators
import Amazon_Creators_Test_Support
import Testing

@Suite struct `Amazon.Creators.API.Laws Tests` {}

extension `Amazon.Creators.API.Laws Tests` {
    @Test
    func `a call is read back from its own request`() throws {
        let call = Amazon.Creators.API.Call.reports(.v1(.getReport(.init(filename: "report.tsv"))))

        #expect(try Amazon.Creators.API.Laws.reads(call))
    }
}
