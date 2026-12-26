import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicFacetCounts: Hashable, Sendable, JSON.Coded {
        public var facet: Langfuse.UnstableTopicFacetRef
        @Named("mapId")
        public var mapId: String
        @Named("mapKind")
        public var mapKind: Langfuse.UnstableTopicFacetCounts.MapKind
        @Named("mapName")
        public var mapName: String
        public var window: Langfuse.UnstableTopicWindow
        public var counts: Langfuse.UnstableTopicStatusCounts
        @Named("clusteringRunId")
        public var clusteringRunId: String?

        public init(
            facet: Langfuse.UnstableTopicFacetRef,
            mapId: String,
            mapKind: Langfuse.UnstableTopicFacetCounts.MapKind,
            mapName: String,
            window: Langfuse.UnstableTopicWindow,
            counts: Langfuse.UnstableTopicStatusCounts,
            clusteringRunId: String? = nil
        ) {
            self.facet = facet
            self.mapId = mapId
            self.mapKind = mapKind
            self.mapName = mapName
            self.window = window
            self.counts = counts
            self.clusteringRunId = clusteringRunId
        }
    }
}

extension Langfuse.UnstableTopicFacetCounts.MapKind {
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

extension Langfuse.UnstableTopicFacetCounts {
    public enum MapKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case snapshot
        case other(String)
    }
}
