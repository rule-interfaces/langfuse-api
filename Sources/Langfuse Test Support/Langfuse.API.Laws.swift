public import Langfuse

extension Langfuse.API {
    public enum Laws {}
}

extension Langfuse.API.Laws {
    public static func reads(_ call: Langfuse.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Langfuse.API.router)
    }
}
