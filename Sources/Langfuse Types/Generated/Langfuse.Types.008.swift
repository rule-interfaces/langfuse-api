public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LlmConnection: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var provider: String
        public var adapter: String
        @Named("displaySecretKey")
        public var displaySecretKey: String
        @Named("customModels")
        public var customModels: [String]
        @Named("withDefaultModels")
        public var withDefaultModels: Bool
        @Named("extraHeaderKeys")
        public var extraHeaderKeys: [String]
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("baseURL")
        public var baseURL: String?
        public var config: JSON?

        public init(
            id: String,
            provider: String,
            adapter: String,
            displaySecretKey: String,
            customModels: [String],
            withDefaultModels: Bool,
            extraHeaderKeys: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            baseURL: String? = nil,
            config: JSON? = nil
        ) {
            self.id = id
            self.provider = provider
            self.adapter = adapter
            self.displaySecretKey = displaySecretKey
            self.customModels = customModels
            self.withDefaultModels = withDefaultModels
            self.extraHeaderKeys = extraHeaderKeys
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.baseURL = baseURL
            self.config = config
        }
    }
}
