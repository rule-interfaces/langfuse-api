import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicWithStatus: Hashable, Sendable, JSON.Coded {
        @Named("inCurrentMap")
        public var inCurrentMap: Bool
        public var window: Langfuse.UnstableTopicWindow
        @Named("stableId")
        public var stableId: String
        @Named("versionId")
        public var versionId: String
        public var name: String
        public var description: String
        public var facet: Langfuse.UnstableTopicFacetRef
        @Named("mapId")
        public var mapId: String
        @Named("mapKind")
        public var mapKind: Langfuse.UnstableTopicWithStatus.MapKind
        @Named("mapName")
        public var mapName: String
        @Named("clusteringRunId")
        public var clusteringRunId: String
        @Named("traceCount")
        public var traceCount: Int64

        public init(
            inCurrentMap: Bool,
            window: Langfuse.UnstableTopicWindow,
            stableId: String,
            versionId: String,
            name: String,
            description: String,
            facet: Langfuse.UnstableTopicFacetRef,
            mapId: String,
            mapKind: Langfuse.UnstableTopicWithStatus.MapKind,
            mapName: String,
            clusteringRunId: String,
            traceCount: Int64
        ) {
            self.inCurrentMap = inCurrentMap
            self.window = window
            self.stableId = stableId
            self.versionId = versionId
            self.name = name
            self.description = description
            self.facet = facet
            self.mapId = mapId
            self.mapKind = mapKind
            self.mapName = mapName
            self.clusteringRunId = clusteringRunId
            self.traceCount = traceCount
        }
    }
}

extension Langfuse.UnstableTopicWithStatus.MapKind {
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

extension Langfuse.UnstableTopicWithStatus {
    public enum MapKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case snapshot
        case other(String)
    }
}
