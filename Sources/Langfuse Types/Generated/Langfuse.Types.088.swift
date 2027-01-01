public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake)
    public struct UnstableDashboard: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var description: String
        public var definition: Langfuse.UnstableDashboardDefinition
        public var filters: [Langfuse.UnstableDashboardWidgetFilter]
        @Named("defaultDateRange")
        public var defaultDateRange: String?

        public init(
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            description: String,
            definition: Langfuse.UnstableDashboardDefinition,
            filters: [Langfuse.UnstableDashboardWidgetFilter],
            defaultDateRange: String? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.name = name
            self.description = description
            self.definition = definition
            self.filters = filters
            self.defaultDateRange = defaultDateRange
        }
    }
}
