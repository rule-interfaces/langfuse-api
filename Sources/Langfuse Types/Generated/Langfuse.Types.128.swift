import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCodeEvaluatorRequest: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.UpdateCodeEvaluatorRequest.TypeValue
        @Named("sourceCode")
        public var sourceCode: String
        @Named("sourceCodeLanguage")
        public var sourceCodeLanguage: Langfuse.UpdateCodeEvaluatorRequest.SourceCodeLanguage
        public var name: String?
        public var description: String?

        public init(sourceCode: String, sourceCodeLanguage: Langfuse.UpdateCodeEvaluatorRequest.SourceCodeLanguage, name: String? = nil, description: String? = nil) {
            self.sourceCode = sourceCode
            self.sourceCodeLanguage = sourceCodeLanguage
            self.name = name
            self.description = description
            self.type = .code
        }

        private init(
            type: Langfuse.UpdateCodeEvaluatorRequest.TypeValue,
            sourceCode: String,
            sourceCodeLanguage: Langfuse.UpdateCodeEvaluatorRequest.SourceCodeLanguage,
            name: String?,
            description: String?
        ) {
            self.type = type
            self.sourceCode = sourceCode
            self.sourceCodeLanguage = sourceCodeLanguage
            self.name = name
            self.description = description
        }
    }
}

extension Langfuse.UpdateCodeEvaluatorRequest.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.UpdateCodeEvaluatorRequest.SourceCodeLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PYTHON": .python
            case "TYPESCRIPT": .typescript
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .python: "PYTHON"
        case .typescript: "TYPESCRIPT"
        case .other(let value): value
        }
    }
}

extension Langfuse.UpdateCodeEvaluatorRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case code
    }
}

extension Langfuse.UpdateCodeEvaluatorRequest {
    public enum SourceCodeLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case python
        case typescript
        case other(String)
    }
}
