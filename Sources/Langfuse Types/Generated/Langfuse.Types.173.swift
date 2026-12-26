public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableInvalidDashboardWidget: Hashable, Sendable, JSON.Coded {
        public let invalid: Langfuse.UnstableInvalidDashboardWidget.Invalid
        public var view: String
        @Named("chartType")
        public var chartType: String
        public var definition: JSON
        public var dimensions: JSON
        public var metrics: JSON
        public var filters: JSON
        @Named("chartConfig")
        public var chartConfig: JSON
        public var id: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var description: String
        public var revision: Int64?

        public init(
            view: String,
            chartType: String,
            definition: JSON,
            dimensions: JSON,
            metrics: JSON,
            filters: JSON,
            chartConfig: JSON,
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            description: String,
            revision: Int64? = nil
        ) {
            self.view = view
            self.chartType = chartType
            self.definition = definition
            self.dimensions = dimensions
            self.metrics = metrics
            self.filters = filters
            self.chartConfig = chartConfig
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.name = name
            self.description = description
            self.revision = revision
            self.invalid = .`true`
        }

        private init(
            invalid: Langfuse.UnstableInvalidDashboardWidget.Invalid,
            view: String,
            chartType: String,
            definition: JSON,
            dimensions: JSON,
            metrics: JSON,
            filters: JSON,
            chartConfig: JSON,
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            description: String,
            revision: Int64?
        ) {
            self.invalid = invalid
            self.view = view
            self.chartType = chartType
            self.definition = definition
            self.dimensions = dimensions
            self.metrics = metrics
            self.filters = filters
            self.chartConfig = chartConfig
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.name = name
            self.description = description
            self.revision = revision
        }
    }
}

extension Langfuse.UnstableInvalidDashboardWidget.Invalid {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Langfuse.UnstableInvalidDashboardWidget {
    public enum Invalid: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
