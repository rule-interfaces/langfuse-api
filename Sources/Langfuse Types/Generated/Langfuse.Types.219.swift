import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableTopicStatusCounts: Hashable, Sendable, JSON.Coded {
        public var assigned: Int64
        public var outlier: Int64
        @Named("awaitingMap")
        public var awaitingMap: Int64
        @Named("notApplicable")
        public var notApplicable: Int64
        @Named("insufficientInput")
        public var insufficientInput: Int64
        @Named("emptyInput")
        public var emptyInput: Int64
        @Named("inputTooLarge")
        public var inputTooLarge: Int64

        public init(assigned: Int64, outlier: Int64, awaitingMap: Int64, notApplicable: Int64, insufficientInput: Int64, emptyInput: Int64, inputTooLarge: Int64) {
            self.assigned = assigned
            self.outlier = outlier
            self.awaitingMap = awaitingMap
            self.notApplicable = notApplicable
            self.insufficientInput = insufficientInput
            self.emptyInput = emptyInput
            self.inputTooLarge = inputTooLarge
        }
    }
}
