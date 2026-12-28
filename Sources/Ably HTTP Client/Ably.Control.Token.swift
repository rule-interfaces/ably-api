#if HTTPClient
    import Ably_Access

    extension Ably.Control.Token {
        var bearer: String { self.rawValue }
    }
#endif
