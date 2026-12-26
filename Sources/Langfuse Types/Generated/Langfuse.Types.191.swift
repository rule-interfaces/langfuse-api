public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicAssignment: Hashable, Sendable, JSON.Coded {
        @Named("traceId")
        public var traceId: String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("facetId")
        public var facetId: String
        @Named("facetName")
        public var facetName: String
        @Named("facetVersion")
        public var facetVersion: Int64
        @Named("mapId")
        public var mapId: String
        @Named("mapKind")
        public var mapKind: Langfuse.UnstableTopicAssignment.MapKind
        @Named("mapName")
        public var mapName: String
        public var status: Langfuse.UnstableTopicAssignment.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("clusteringRunId")
        public var clusteringRunId: String?
        public var topic: Langfuse.UnstableTopicAssignmentTopic?

        public init(
            traceId: String,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            facetId: String,
            facetName: String,
            facetVersion: Int64,
            mapId: String,
            mapKind: Langfuse.UnstableTopicAssignment.MapKind,
            mapName: String,
            status: Langfuse.UnstableTopicAssignment.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            clusteringRunId: String? = nil,
            topic: Langfuse.UnstableTopicAssignmentTopic? = nil
        ) {
            self.traceId = traceId
            self.timestamp = timestamp
            self.facetId = facetId
            self.facetName = facetName
            self.facetVersion = facetVersion
            self.mapId = mapId
            self.mapKind = mapKind
            self.mapName = mapName
            self.status = status
            self.createdAt = createdAt
            self.clusteringRunId = clusteringRunId
            self.topic = topic
        }
    }
}

extension Langfuse.UnstableTopicAssignment.MapKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "live": .live
            case "snapshot": .snapshot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .live: "live"
        case .snapshot: "snapshot"
        case .other(let value): value
        }
    }
}

extension Langfuse.UnstableTopicAssignment.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "assigned": .assigned
            case "outlier": .outlier
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .assigned: "assigned"
        case .outlier: "outlier"
        case .other(let value): value
        }
    }
}

extension Langfuse.UnstableTopicAssignment {
    public enum MapKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case snapshot
        case other(String)
    }
}

extension Langfuse.UnstableTopicAssignment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assigned
        case outlier
        case other(String)
    }
}
