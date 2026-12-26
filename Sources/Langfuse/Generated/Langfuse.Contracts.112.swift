public import Coder
public import IETF_RFC_3339
public import Langfuse_Types

extension Langfuse.Path.V3 {
    public struct Scores: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.V3 {
    public var scores: Langfuse.Path.V3.Scores { .init(contract: contract) }
}

extension Langfuse.Path.V3.Scores {
    public func list(
        limit: Int64? = nil,
        cursor: String? = nil,
        fields: String? = nil,
        id: String? = nil,
        name: String? = nil,
        source: String? = nil,
        dataType: String? = nil,
        environment: String? = nil,
        configId: String? = nil,
        queueId: String? = nil,
        authorUserId: String? = nil,
        value: String? = nil,
        valueMin: Double? = nil,
        valueMax: Double? = nil,
        traceId: String? = nil,
        sessionId: String? = nil,
        observationId: String? = nil,
        experimentId: String? = nil,
        fromTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        toTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.GetScoresV3Response {
        try await self.contract.v3.scores.list(
            LangfuseContracts.API.V3.Scores.Request.ListQuery(
                limit: limit,
                cursor: cursor,
                fields: fields,
                id: id,
                name: name,
                source: source,
                dataType: dataType,
                environment: environment,
                configId: configId,
                queueId: queueId,
                authorUserId: authorUserId,
                value: value,
                valueMin: valueMin,
                valueMax: valueMax,
                traceId: traceId,
                sessionId: sessionId,
                observationId: observationId,
                experimentId: experimentId,
                fromTimestamp: fromTimestamp,
                toTimestamp: toTimestamp
            )
        )
    }
}
