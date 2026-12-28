public import Ably_Control

extension Ably.Control.API {
    public enum Laws {}
}

extension Ably.Control.API.Laws {
    public static func reads(_ call: Ably.Control.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Ably.Control.API.router)
    }
}
