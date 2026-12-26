import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAnnotationQueueItemResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var message: String

        public init(success: Bool, message: String) {
            self.success = success
            self.message = message
        }
    }
}

extension Langfuse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAnnotationQueueAssignmentResponse: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String
        @Named("queueId")
        public var queueId: String
        @Named("projectId")
        public var projectId: String

        public init(userId: String, queueId: String, projectId: String) {
            self.userId = userId
            self.queueId = queueId
            self.projectId = projectId
        }
    }
}
