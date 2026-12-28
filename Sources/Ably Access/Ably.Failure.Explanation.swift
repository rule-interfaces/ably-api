import Coder_Macros
import JSON
import JSON_Macros

extension Ably.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    struct Explanation: JSON.Coded, Hashable, Sendable {
        var error: JSON?
        var code: Int?
        var message: String?

        init(error: JSON? = nil, code: Int? = nil, message: String? = nil) {
            self.error = error
            self.code = code
            self.message = message
        }
    }
}

extension Ably.Failure.Explanation {
    var number: Int? { member("code").flatMap(Self.integer) ?? code }

    var reason: String? { member("message").flatMap(Self.text) ?? message }

    private func member(_ key: String) -> JSON? {
        error?.object?.first { $0.key == key }?.value
    }

    private static func integer(_ value: JSON) -> Int? {
        do throws(JSON.Error) {
            return try Int.coder.parse(json: value)
        } catch {
            return nil
        }
    }

    private static func text(_ value: JSON) -> String? {
        do throws(JSON.Error) {
            return try String.coder.parse(json: value)
        } catch {
            return nil
        }
    }
}
