public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Langfuse_Types

extension LangfuseContracts.API.Unstable.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BillableUnits: BillableUnits.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LangfuseContracts.API.Unstable.Organizations.BillableUnits.Request.GetQuery) async throws(Langfuse.Failure) -> Langfuse.UnstableBillableUnitsResponse
        }
    }
}

extension LangfuseContracts.API.Unstable.Organizations.BillableUnits: HTTP.Interface {}

extension LangfuseContracts.API.Unstable.Organizations.BillableUnits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/public/unstable/organizations/billable-units"
        HTTP.Query.form(LangfuseContracts.API.Unstable.Organizations.BillableUnits.Request.GetQuery.self)
    }
}

extension LangfuseContracts.API.Unstable.Organizations.BillableUnits {
    public enum Request {}
}

extension LangfuseContracts.API.Unstable.Organizations.BillableUnits.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("fromTimestamp")
        public var fromTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("toTimestamp")
        public var toTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var granularity: LangfuseContracts.API.Unstable.Organizations.BillableUnits.Request.GetQuery.Granularity?

        public init(
            fromTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            toTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            granularity: LangfuseContracts.API.Unstable.Organizations.BillableUnits.Request.GetQuery.Granularity? = nil
        ) {
            self.fromTimestamp = fromTimestamp
            self.toTimestamp = toTimestamp
            self.granularity = granularity
        }
    }
}

extension LangfuseContracts.API.Unstable.Organizations.BillableUnits.Request.GetQuery.Granularity {
    public var description: String { rawValue }
}

extension LangfuseContracts.API.Unstable.Organizations.BillableUnits.Request.GetQuery {
    public enum Granularity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hour
        case day
        case week
        case month
    }
}
