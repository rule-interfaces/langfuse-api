import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetItemMediaReference: Hashable, Sendable, JSON.Coded {
        public var field: Langfuse.DatasetItemMediaReference.Field
        @Named("referenceString")
        public var referenceString: String
        @Named("jsonPath")
        public var jsonPath: String
        public var media: Langfuse.DatasetItemMediaReferenceMedia

        public init(field: Langfuse.DatasetItemMediaReference.Field, referenceString: String, jsonPath: String, media: Langfuse.DatasetItemMediaReferenceMedia) {
            self.field = field
            self.referenceString = referenceString
            self.jsonPath = jsonPath
            self.media = media
        }
    }
}

extension Langfuse.DatasetItemMediaReference.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "input": .input
            case "expectedOutput": .expectedOutput
            case "metadata": .metadata
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .input: "input"
        case .expectedOutput: "expectedOutput"
        case .metadata: "metadata"
        case .other(let value): value
        }
    }
}

extension Langfuse.DatasetItemMediaReference {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case input
        case expectedOutput
        case metadata
        case other(String)
    }
}
