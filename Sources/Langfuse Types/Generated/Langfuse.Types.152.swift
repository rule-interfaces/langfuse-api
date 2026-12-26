import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationScheme: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String
        @Named("specUri")
        public var specUri: String
        public var type: String
        public var primary: Bool

        public init(name: String, description: String, specUri: String, type: String, primary: Bool) {
            self.name = name
            self.description = description
            self.specUri = specUri
            self.type = type
            self.primary = primary
        }
    }
}
