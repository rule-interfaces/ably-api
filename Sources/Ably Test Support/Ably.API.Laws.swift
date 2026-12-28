public import Ably

extension Ably.API {
    public enum Laws {}
}

extension Ably.API.Laws {
    public static func reads(_ call: Ably.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Ably.API.router)
    }
}
