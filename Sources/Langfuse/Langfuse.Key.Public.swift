public import Langfuse_Types

extension Langfuse.Key {
    @frozen public struct Public: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Langfuse.Key.Public: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Langfuse.Key.Public: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}
