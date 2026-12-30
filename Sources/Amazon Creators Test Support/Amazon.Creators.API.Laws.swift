public import Amazon_Creators

extension Amazon.Creators.API {
    public enum Laws {}
}

extension Amazon.Creators.API.Laws {
    public static func reads(_ call: Amazon.Creators.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.Creators.API.router)
    }
}
