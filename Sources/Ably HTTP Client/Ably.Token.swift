#if HTTPClient
    import Ably_Access

    extension Ably.Token {
        var bearer: String { self.rawValue }
    }
#endif
