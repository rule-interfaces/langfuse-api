public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationApiKey: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("publicKey")
        public var publicKey: String
        @Named("displaySecretKey")
        public var displaySecretKey: String
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUsedAt")
        public var lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var note: String?
        public var role: String?

        public init(
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            publicKey: String,
            displaySecretKey: String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            note: String? = nil,
            role: String? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.publicKey = publicKey
            self.displaySecretKey = displaySecretKey
            self.expiresAt = expiresAt
            self.lastUsedAt = lastUsedAt
            self.name = name
            self.note = note
            self.role = role
        }
    }
}
