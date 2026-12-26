public import Coder
public import IETF_RFC_3339
public import Langfuse_Types

extension Langfuse.Path.V2 {
    public struct Observations: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.V2 {
    public var observations: Langfuse.Path.V2.Observations { .init(contract: contract) }
}

extension Langfuse.Path.V2.Observations {
    public func list(
        fields: String? = nil,
        expandMetadata: String? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        parseIoAsJson: Bool? = nil,
        name: String? = nil,
        userId: String? = nil,
        sessionId: String? = nil,
        type: String? = nil,
        traceId: String? = nil,
        level: LangfuseContracts.API.V2.Observations.Request.ListQuery.Level? = nil,
        parentObservationId: String? = nil,
        isRootObservation: Bool? = nil,
        environment: [String]? = nil,
        fromStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        toStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        version: String? = nil,
        filter: String? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.ObservationsV2Response {
        try await self.contract.v2.observations.list(
            LangfuseContracts.API.V2.Observations.Request.ListQuery(
                fields: fields,
                expandMetadata: expandMetadata,
                limit: limit,
                cursor: cursor,
                parseIoAsJson: parseIoAsJson,
                name: name,
                userId: userId,
                sessionId: sessionId,
                type: type,
                traceId: traceId,
                level: level,
                parentObservationId: parentObservationId,
                isRootObservation: isRootObservation,
                environment: environment,
                fromStartTime: fromStartTime,
                toStartTime: toStartTime,
                version: version,
                filter: filter
            )
        )
    }
}
