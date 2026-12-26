public import Coder
public import IETF_RFC_3339
public import Langfuse_Types

extension Langfuse.Path.Unstable.Organizations {
    public struct BillableUnits: Sendable {
        package let contract: LangfuseContracts.API
    }
}

extension Langfuse.Path.Unstable.Organizations {
    public var billableUnits: Langfuse.Path.Unstable.Organizations.BillableUnits { .init(contract: contract) }
}

extension Langfuse.Path.Unstable.Organizations.BillableUnits {
    public func get(
        fromTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        toTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        granularity: LangfuseContracts.API.Unstable.Organizations.BillableUnits.Request.GetQuery.Granularity? = nil
    ) async throws(Langfuse.Failure) -> Langfuse.UnstableBillableUnitsResponse {
        try await self.contract.unstable.organizations.billableUnits.get(
            LangfuseContracts.API.Unstable.Organizations.BillableUnits.Request.GetQuery(fromTimestamp: fromTimestamp, toTimestamp: toTimestamp, granularity: granularity)
        )
    }
}
