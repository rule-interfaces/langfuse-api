public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluationRule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Named("createdBy")
        public var createdBy: Langfuse.Creator
        public var enabled: Bool
        public var sampling: Double
        public var filter: [Langfuse.EvaluationRuleReadFilter]
        @Named("evaluatorAssignments")
        public var evaluatorAssignments: [Langfuse.EvaluatorAssignment]
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var target: String?

        public init(
            id: String,
            name: String,
            createdBy: Langfuse.Creator,
            enabled: Bool,
            sampling: Double,
            filter: [Langfuse.EvaluationRuleReadFilter],
            evaluatorAssignments: [Langfuse.EvaluatorAssignment],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            target: String? = nil
        ) {
            self.id = id
            self.name = name
            self.createdBy = createdBy
            self.enabled = enabled
            self.sampling = sampling
            self.filter = filter
            self.evaluatorAssignments = evaluatorAssignments
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.target = target
        }
    }
}
