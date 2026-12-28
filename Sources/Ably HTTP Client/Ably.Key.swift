#if HTTPClient
    import Ably_Access
    import IETF_RFC_7617
    import IETF_RFC_9110

    extension Ably.Key {
        func credentials() throws(IETF.RFC.`9110`.Field.Error) -> IETF.RFC.`7617`.Basic {
            let text = self.rawValue
            let parts = text.split(separator: ":", maxSplits: 1, omittingEmptySubsequences: false)
            guard parts.count == 2 else { throw .invalidFieldValue(value: "", reason: "an Ably key is its name and its secret, joined by a colon") }
            do throws(IETF.RFC.`7617`.Basic.Error) {
                return try IETF.RFC.`7617`.Basic(userID: String(parts[0]), password: String(parts[1]))
            } catch {
                throw .invalidFieldValue(value: "", reason: "\(error)")
            }
        }
    }
#endif
