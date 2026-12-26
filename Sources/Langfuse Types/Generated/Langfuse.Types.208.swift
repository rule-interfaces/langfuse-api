import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    public enum ScoreSubjectV3: Hashable, Sendable, JSON.Coded {
        indirect case scoreSubjectTraceV3(Langfuse.ScoreSubjectV3.ScoreSubjectTraceV3)
        indirect case scoreSubjectObservationV3(Langfuse.ScoreSubjectV3.ScoreSubjectObservationV3)
        indirect case scoreSubjectSessionV3(Langfuse.ScoreSubjectV3.ScoreSubjectSessionV3)
        indirect case scoreSubjectExperimentV3(Langfuse.ScoreSubjectV3.ScoreSubjectExperimentV3)
        case other(JSON)
    }
}

extension Langfuse.ScoreSubjectV3.ScoreSubjectTraceV3.Kind {
    public var description: String { rawValue }
}

extension Langfuse.ScoreSubjectV3.ScoreSubjectTraceV3 {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case trace
    }
}

extension Langfuse.ScoreSubjectV3.ScoreSubjectObservationV3.Kind {
    public var description: String { rawValue }
}

extension Langfuse.ScoreSubjectV3.ScoreSubjectObservationV3 {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case observation
    }
}

extension Langfuse.ScoreSubjectV3.ScoreSubjectSessionV3.Kind {
    public var description: String { rawValue }
}

extension Langfuse.ScoreSubjectV3.ScoreSubjectSessionV3 {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case session
    }
}

extension Langfuse.ScoreSubjectV3.ScoreSubjectExperimentV3.Kind {
    public var description: String { rawValue }
}

extension Langfuse.ScoreSubjectV3.ScoreSubjectExperimentV3 {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experiment
    }
}

extension Langfuse.ScoreSubjectV3 {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("trace") { return .scoreSubjectTraceV3(try Langfuse.ScoreSubjectV3.ScoreSubjectTraceV3.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("observation") { return .scoreSubjectObservationV3(try Langfuse.ScoreSubjectV3.ScoreSubjectObservationV3.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("session") { return .scoreSubjectSessionV3(try Langfuse.ScoreSubjectV3.ScoreSubjectSessionV3.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("experiment") { return .scoreSubjectExperimentV3(try Langfuse.ScoreSubjectV3.ScoreSubjectExperimentV3.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .scoreSubjectTraceV3(let value): try Langfuse.ScoreSubjectV3.ScoreSubjectTraceV3.coder.json(value)
                case .scoreSubjectObservationV3(let value): try Langfuse.ScoreSubjectV3.ScoreSubjectObservationV3.coder.json(value)
                case .scoreSubjectSessionV3(let value): try Langfuse.ScoreSubjectV3.ScoreSubjectSessionV3.coder.json(value)
                case .scoreSubjectExperimentV3(let value): try Langfuse.ScoreSubjectV3.ScoreSubjectExperimentV3.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Langfuse.ScoreSubjectV3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScoreSubjectTraceV3: Hashable, Sendable, JSON.Coded {
        public let kind: Langfuse.ScoreSubjectV3.ScoreSubjectTraceV3.Kind
        public var id: String

        public init(id: String) {
            self.id = id
            self.kind = .trace
        }

        private init(kind: Langfuse.ScoreSubjectV3.ScoreSubjectTraceV3.Kind, id: String) {
            self.kind = kind
            self.id = id
        }
    }
}

extension Langfuse.ScoreSubjectV3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScoreSubjectObservationV3: Hashable, Sendable, JSON.Coded {
        public let kind: Langfuse.ScoreSubjectV3.ScoreSubjectObservationV3.Kind
        public var id: String
        @Named("traceId")
        public var traceId: String?

        public init(id: String, traceId: String? = nil) {
            self.id = id
            self.traceId = traceId
            self.kind = .observation
        }

        private init(kind: Langfuse.ScoreSubjectV3.ScoreSubjectObservationV3.Kind, id: String, traceId: String?) {
            self.kind = kind
            self.id = id
            self.traceId = traceId
        }
    }
}

extension Langfuse.ScoreSubjectV3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScoreSubjectSessionV3: Hashable, Sendable, JSON.Coded {
        public let kind: Langfuse.ScoreSubjectV3.ScoreSubjectSessionV3.Kind
        public var id: String

        public init(id: String) {
            self.id = id
            self.kind = .session
        }

        private init(kind: Langfuse.ScoreSubjectV3.ScoreSubjectSessionV3.Kind, id: String) {
            self.kind = kind
            self.id = id
        }
    }
}

extension Langfuse.ScoreSubjectV3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScoreSubjectExperimentV3: Hashable, Sendable, JSON.Coded {
        public let kind: Langfuse.ScoreSubjectV3.ScoreSubjectExperimentV3.Kind
        public var id: String

        public init(id: String) {
            self.id = id
            self.kind = .experiment
        }

        private init(kind: Langfuse.ScoreSubjectV3.ScoreSubjectExperimentV3.Kind, id: String) {
            self.kind = kind
            self.id = id
        }
    }
}
