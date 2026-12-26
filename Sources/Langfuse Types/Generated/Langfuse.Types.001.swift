public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedAnnotationQueueItems: Hashable, Sendable, JSON.Coded {
        public var data: [Langfuse.AnnotationQueueItem]
        public var meta: Langfuse.PageMeta

        public init(data: [Langfuse.AnnotationQueueItem], meta: Langfuse.PageMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
