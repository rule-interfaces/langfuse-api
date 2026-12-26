public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Experiment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("itemCount")
        public var itemCount: Int64
        public var description: String?
        @Named("datasetId")
        public var datasetId: String?
        public var metadata: JSON?
        public var scores: [Langfuse.ScoreV3]?

        public init(
            id: String,
            name: String,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            itemCount: Int64,
            description: String? = nil,
            datasetId: String? = nil,
            metadata: JSON? = nil,
            scores: [Langfuse.ScoreV3]? = nil
        ) {
            self.id = id
            self.name = name
            self.startTime = startTime
            self.endTime = endTime
            self.itemCount = itemCount
            self.description = description
            self.datasetId = datasetId
            self.metadata = metadata
            self.scores = scores
        }
    }
}
