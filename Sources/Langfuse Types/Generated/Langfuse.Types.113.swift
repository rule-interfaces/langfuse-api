import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptVariableMappingInput: Hashable, Sendable, JSON.Coded {
        public var variable: String
        public var source: Langfuse.PromptVariableMappingInput.Source
        @Named("jsonPath")
        public var jsonPath: String?

        public init(variable: String, source: Langfuse.PromptVariableMappingInput.Source, jsonPath: String? = nil) {
            self.variable = variable
            self.source = source
            self.jsonPath = jsonPath
        }
    }
}

extension Langfuse.PromptVariableMappingInput.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "input": .input
            case "output": .output
            case "metadata": .metadata
            case "tool_calls": .toolCalls
            case "expected_output": .expectedOutput
            case "experiment_item_metadata": .experimentItemMetadata
            case "threads": .threads
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .input: "input"
        case .output: "output"
        case .metadata: "metadata"
        case .toolCalls: "tool_calls"
        case .expectedOutput: "expected_output"
        case .experimentItemMetadata: "experiment_item_metadata"
        case .threads: "threads"
        case .other(let value): value
        }
    }
}

extension Langfuse.PromptVariableMappingInput {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case input
        case output
        case metadata
        case toolCalls
        case expectedOutput
        case experimentItemMetadata
        case threads
        case other(String)
    }
}
