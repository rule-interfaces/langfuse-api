import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicFacetDisplayInput: Hashable, Sendable, JSON.Coded {
        @Named("hiddenLabels")
        public var hiddenLabels: [String]?
        @Named("labelColors")
        public var labelColors: [String: Langfuse.UnstableTopicFacetDisplayInput.LabelColors]?

        public init(hiddenLabels: [String]? = nil, labelColors: [String: Langfuse.UnstableTopicFacetDisplayInput.LabelColors]? = nil) {
            self.hiddenLabels = hiddenLabels
            self.labelColors = labelColors
        }
    }
}

extension Langfuse.UnstableTopicFacetDisplayInput.LabelColors {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "violet": .violet
            case "blue": .blue
            case "amber": .amber
            case "pink": .pink
            case "green": .green
            case "teal": .teal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .violet: "violet"
        case .blue: "blue"
        case .amber: "amber"
        case .pink: "pink"
        case .green: "green"
        case .teal: "teal"
        case .other(let value): value
        }
    }
}

extension Langfuse.UnstableTopicFacetDisplayInput {
    public enum LabelColors: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case violet
        case blue
        case amber
        case pink
        case green
        case teal
        case other(String)
    }
}
