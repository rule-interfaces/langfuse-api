import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembershipResponse: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String
        public var role: Langfuse.MembershipResponse.Role
        public var email: String
        public var name: String

        public init(userId: String, role: Langfuse.MembershipResponse.Role, email: String, name: String) {
            self.userId = userId
            self.role = role
            self.email = email
            self.name = name
        }
    }
}

extension Langfuse.MembershipResponse.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OWNER": .owner
            case "ADMIN": .admin
            case "MEMBER": .member
            case "VIEWER": .viewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "OWNER"
        case .admin: "ADMIN"
        case .member: "MEMBER"
        case .viewer: "VIEWER"
        case .other(let value): value
        }
    }
}

extension Langfuse.MembershipResponse {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case admin
        case member
        case viewer
        case other(String)
    }
}
