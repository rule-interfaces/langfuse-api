public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAnnotationQueueAssignmentResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool

        public init(success: Bool) {
            self.success = success
        }
    }
}

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedAnnotationQueues: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.AnnotationQueue]
        public var meta: Langfuse.PageMeta

        public init(data: [Langfuse.AnnotationQueue], meta: Langfuse.PageMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
