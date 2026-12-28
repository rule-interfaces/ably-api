import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngressMongodbChangestreamRuleResponse: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.IngressMongodbChangestreamRuleResponse.RuleType
        public var id: String?
        @Named("appId")
        public var appId: String?
        public var version: String?
        public var status: String?
        public var created: Int64?
        public var modified: Int64?
        public var target: Ably.Control.IngressMongodbChangestreamRuleResponse.Target?

        public init(
            id: String? = nil,
            appId: String? = nil,
            version: String? = nil,
            status: String? = nil,
            created: Int64? = nil,
            modified: Int64? = nil,
            target: Ably.Control.IngressMongodbChangestreamRuleResponse.Target? = nil
        ) {
            self.id = id
            self.appId = appId
            self.version = version
            self.status = status
            self.created = created
            self.modified = modified
            self.target = target
            self.ruleType = .ingressMongodb
        }

        private init(
            ruleType: Ably.Control.IngressMongodbChangestreamRuleResponse.RuleType,
            id: String?,
            appId: String?,
            version: String?,
            status: String?,
            created: Int64?,
            modified: Int64?,
            target: Ably.Control.IngressMongodbChangestreamRuleResponse.Target?
        ) {
            self.ruleType = ruleType
            self.id = id
            self.appId = appId
            self.version = version
            self.status = status
            self.created = created
            self.modified = modified
            self.target = target
        }
    }
}

extension Ably.Control.IngressMongodbChangestreamRuleResponse.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.IngressMongodbChangestreamRuleResponse.Target.FullDocument {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "whenAvailable": .whenAvailable
            case "updateLookup": .updateLookup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .whenAvailable: "whenAvailable"
        case .updateLookup: "updateLookup"
        case .other(let value): value
        }
    }
}

extension Ably.Control.IngressMongodbChangestreamRuleResponse.Target.FullDocumentBeforeChange {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "whenAvailable": .whenAvailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .whenAvailable: "whenAvailable"
        case .other(let value): value
        }
    }
}

extension Ably.Control.IngressMongodbChangestreamRuleResponse.Target.PrimarySite {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu-central-1-A": .euCentral1A
            case "eu-west-1-A": .euWest1A
            case "us-east-1-A": .usEast1A
            case "us-east-2-A": .usEast2A
            case "us-west-1-A": .usWest1A
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .euCentral1A: "eu-central-1-A"
        case .euWest1A: "eu-west-1-A"
        case .usEast1A: "us-east-1-A"
        case .usEast2A: "us-east-2-A"
        case .usWest1A: "us-west-1-A"
        case .other(let value): value
        }
    }
}

extension Ably.Control.IngressMongodbChangestreamRuleResponse.Target {
    public enum FullDocument: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case whenAvailable
        case updateLookup
        case other(String)
    }
}

extension Ably.Control.IngressMongodbChangestreamRuleResponse.Target {
    public enum FullDocumentBeforeChange: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case whenAvailable
        case other(String)
    }
}

extension Ably.Control.IngressMongodbChangestreamRuleResponse.Target {
    public enum PrimarySite: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case euCentral1A
        case euWest1A
        case usEast1A
        case usEast2A
        case usWest1A
        case other(String)
    }
}

extension Ably.Control.IngressMongodbChangestreamRuleResponse {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ingressMongodb = "ingress/mongodb"
    }
}

extension Ably.Control.IngressMongodbChangestreamRuleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var database: String?
        public var collection: String?
        public var pipeline: String?
        @Named("fullDocument")
        public var fullDocument: Ably.Control.IngressMongodbChangestreamRuleResponse.Target.FullDocument?
        @Named("fullDocumentBeforeChange")
        public var fullDocumentBeforeChange: Ably.Control.IngressMongodbChangestreamRuleResponse.Target.FullDocumentBeforeChange?
        @Named("primarySite")
        public var primarySite: Ably.Control.IngressMongodbChangestreamRuleResponse.Target.PrimarySite?

        public init(
            url: String? = nil,
            database: String? = nil,
            collection: String? = nil,
            pipeline: String? = nil,
            fullDocument: Ably.Control.IngressMongodbChangestreamRuleResponse.Target.FullDocument? = nil,
            fullDocumentBeforeChange: Ably.Control.IngressMongodbChangestreamRuleResponse.Target.FullDocumentBeforeChange? = nil,
            primarySite: Ably.Control.IngressMongodbChangestreamRuleResponse.Target.PrimarySite? = nil
        ) {
            self.url = url
            self.database = database
            self.collection = collection
            self.pipeline = pipeline
            self.fullDocument = fullDocument
            self.fullDocumentBeforeChange = fullDocumentBeforeChange
            self.primarySite = primarySite
        }
    }
}
