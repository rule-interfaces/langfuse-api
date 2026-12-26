public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicSummary: Hashable, Sendable, JSON.Coded {
        @Named("traceId")
        public var traceId: String
        @Named("traceName")
        public var traceName: String
        public var environment: String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("facetId")
        public var facetId: String
        @Named("facetName")
        public var facetName: String
        @Named("facetVersion")
        public var facetVersion: Int64
        public var state: Langfuse.UnstableTopicSummary.State
        @Named("summaryTruncated")
        public var summaryTruncated: Bool
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var summary: String?

        public init(
            traceId: String,
            traceName: String,
            environment: String,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            facetId: String,
            facetName: String,
            facetVersion: Int64,
            state: Langfuse.UnstableTopicSummary.State,
            summaryTruncated: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            summary: String? = nil
        ) {
            self.traceId = traceId
            self.traceName = traceName
            self.environment = environment
            self.timestamp = timestamp
            self.facetId = facetId
            self.facetName = facetName
            self.facetVersion = facetVersion
            self.state = state
            self.summaryTruncated = summaryTruncated
            self.createdAt = createdAt
            self.summary = summary
        }
    }
}

extension Langfuse.UnstableTopicSummary.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "complete": .complete
            case "not_applicable": .notApplicable
            case "insufficient_input": .insufficientInput
            case "empty_input": .emptyInput
            case "input_too_large": .inputTooLarge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "complete"
        case .notApplicable: "not_applicable"
        case .insufficientInput: "insufficient_input"
        case .emptyInput: "empty_input"
        case .inputTooLarge: "input_too_large"
        case .other(let value): value
        }
    }
}

extension Langfuse.UnstableTopicSummary {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case notApplicable
        case insufficientInput
        case emptyInput
        case inputTooLarge
        case other(String)
    }
}
