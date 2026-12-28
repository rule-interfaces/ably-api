import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngressMongodbChangestreamRulePost: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.IngressMongodbChangestreamRulePost.RuleType
        public var target: Ably.Control.IngressMongodbChangestreamRulePost.Target
        public var status: String?

        public init(target: Ably.Control.IngressMongodbChangestreamRulePost.Target, status: String? = nil) {
            self.target = target
            self.status = status
            self.ruleType = .ingressMongodb
        }

        private init(ruleType: Ably.Control.IngressMongodbChangestreamRulePost.RuleType, target: Ably.Control.IngressMongodbChangestreamRulePost.Target, status: String?) {
            self.ruleType = ruleType
            self.target = target
            self.status = status
        }
    }
}

extension Ably.Control.IngressMongodbChangestreamRulePost.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.IngressMongodbChangestreamRulePost.Target.FullDocument {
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

extension Ably.Control.IngressMongodbChangestreamRulePost.Target.FullDocumentBeforeChange {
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

extension Ably.Control.IngressMongodbChangestreamRulePost.Target.PrimarySite {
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

extension Ably.Control.IngressMongodbChangestreamRulePost.Target {
    public enum FullDocument: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case whenAvailable
        case updateLookup
        case other(String)
    }
}

extension Ably.Control.IngressMongodbChangestreamRulePost.Target {
    public enum FullDocumentBeforeChange: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case whenAvailable
        case other(String)
    }
}

extension Ably.Control.IngressMongodbChangestreamRulePost.Target {
    public enum PrimarySite: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case euCentral1A
        case euWest1A
        case usEast1A
        case usEast2A
        case usWest1A
        case other(String)
    }
}

extension Ably.Control.IngressMongodbChangestreamRulePost {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ingressMongodb = "ingress/mongodb"
    }
}

extension Ably.Control.IngressMongodbChangestreamRulePost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var database: String
        public var collection: String
        public var pipeline: String
        @Named("fullDocument")
        public var fullDocument: Ably.Control.IngressMongodbChangestreamRulePost.Target.FullDocument
        @Named("fullDocumentBeforeChange")
        public var fullDocumentBeforeChange: Ably.Control.IngressMongodbChangestreamRulePost.Target.FullDocumentBeforeChange
        @Named("primarySite")
        public var primarySite: Ably.Control.IngressMongodbChangestreamRulePost.Target.PrimarySite

        public init(
            url: String,
            database: String,
            collection: String,
            pipeline: String,
            fullDocument: Ably.Control.IngressMongodbChangestreamRulePost.Target.FullDocument,
            fullDocumentBeforeChange: Ably.Control.IngressMongodbChangestreamRulePost.Target.FullDocumentBeforeChange,
            primarySite: Ably.Control.IngressMongodbChangestreamRulePost.Target.PrimarySite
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
