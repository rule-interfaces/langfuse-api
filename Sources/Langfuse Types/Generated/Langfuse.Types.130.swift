public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservationV2: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("projectId")
        public var projectId: String
        public var type: String
        @Named("traceId")
        public var traceId: String?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("parentObservationId")
        public var parentObservationId: String?
        @Named("isRootObservation")
        public var isRootObservation: Bool?
        public var name: String?
        public var level: Langfuse.ObservationV2.Level?
        @Named("statusMessage")
        public var statusMessage: String?
        public var version: String?
        public var environment: String?
        public var bookmarked: Bool?
        public var `public`: Bool?
        @Named("userId")
        public var userId: String?
        @Named("sessionId")
        public var sessionId: String?
        @Named("completionStartTime")
        public var completionStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var input: JSON?
        public var output: JSON?
        public var metadata: JSON?
        public var model: String?
        @Named("internalModelId")
        public var internalModelId: String?
        @Named("modelParameters")
        public var modelParameters: JSON?
        @Named("usageDetails")
        public var usageDetails: [String: Int64]?
        @Named("costDetails")
        public var costDetails: [String: Double]?
        @Named("totalCost")
        public var totalCost: Double?
        @Named("usagePricingTierName")
        public var usagePricingTierName: String?
        @Named("promptId")
        public var promptId: String?
        @Named("promptName")
        public var promptName: String?
        @Named("promptVersion")
        public var promptVersion: Int64?
        public var latency: Double?
        @Named("timeToFirstToken")
        public var timeToFirstToken: Double?
        @Named("modelId")
        public var modelId: String?
        @Named("inputPrice")
        public var inputPrice: String?
        @Named("outputPrice")
        public var outputPrice: String?
        @Named("totalPrice")
        public var totalPrice: String?
        @Named("traceName")
        public var traceName: String?
        public var tags: [String]?
        public var release: String?

        @inline(never)
        public init(
            id: String,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            projectId: String,
            type: String,
            traceId: String? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            parentObservationId: String? = nil,
            isRootObservation: Bool? = nil,
            name: String? = nil,
            level: Langfuse.ObservationV2.Level? = nil,
            statusMessage: String? = nil,
            version: String? = nil,
            environment: String? = nil,
            bookmarked: Bool? = nil,
            public: Bool? = nil,
            userId: String? = nil,
            sessionId: String? = nil,
            completionStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            input: JSON? = nil,
            output: JSON? = nil,
            metadata: JSON? = nil,
            model: String? = nil,
            internalModelId: String? = nil,
            modelParameters: JSON? = nil,
            usageDetails: [String: Int64]? = nil,
            costDetails: [String: Double]? = nil,
            totalCost: Double? = nil,
            usagePricingTierName: String? = nil,
            promptId: String? = nil,
            promptName: String? = nil,
            promptVersion: Int64? = nil,
            latency: Double? = nil,
            timeToFirstToken: Double? = nil,
            modelId: String? = nil,
            inputPrice: String? = nil,
            outputPrice: String? = nil,
            totalPrice: String? = nil,
            traceName: String? = nil,
            tags: [String]? = nil,
            release: String? = nil
        ) {
            self.id = id
            self.startTime = startTime
            self.projectId = projectId
            self.type = type
            self.traceId = traceId
            self.endTime = endTime
            self.parentObservationId = parentObservationId
            self.isRootObservation = isRootObservation
            self.name = name
            self.level = level
            self.statusMessage = statusMessage
            self.version = version
            self.environment = environment
            self.bookmarked = bookmarked
            self.`public` = `public`
            self.userId = userId
            self.sessionId = sessionId
            self.completionStartTime = completionStartTime
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.input = input
            self.output = output
            self.metadata = metadata
            self.model = model
            self.internalModelId = internalModelId
            self.modelParameters = modelParameters
            self.usageDetails = usageDetails
            self.costDetails = costDetails
            self.totalCost = totalCost
            self.usagePricingTierName = usagePricingTierName
            self.promptId = promptId
            self.promptName = promptName
            self.promptVersion = promptVersion
            self.latency = latency
            self.timeToFirstToken = timeToFirstToken
            self.modelId = modelId
            self.inputPrice = inputPrice
            self.outputPrice = outputPrice
            self.totalPrice = totalPrice
            self.traceName = traceName
            self.tags = tags
            self.release = release
        }
    }
}

extension Langfuse.ObservationV2.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEBUG": .debug
            case "DEFAULT": .`default`
            case "WARNING": .warning
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .debug: "DEBUG"
        case .`default`: "DEFAULT"
        case .warning: "WARNING"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Langfuse.ObservationV2 {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case debug
        case `default`
        case warning
        case error
        case other(String)
    }
}
