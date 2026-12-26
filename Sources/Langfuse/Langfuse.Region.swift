public import Langfuse_Types

extension Langfuse {
    @frozen public enum Region: Hashable, Sendable, CaseIterable {
        case europe
        case unitedStates
        case japan
        case hipaa
    }
}
