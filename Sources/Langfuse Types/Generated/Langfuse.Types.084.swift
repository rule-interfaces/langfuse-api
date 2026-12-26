import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    public enum UnstableCreateDashboardPlacementRequest: Hashable, Sendable, JSON.Coded {
        indirect case unstableCreateWidgetPlacement(Langfuse.UnstableCreateDashboardPlacementRequest.UnstableCreateWidgetPlacement)
        indirect case unstableCreatePresetPlacement(Langfuse.UnstableCreateDashboardPlacementRequest.UnstableCreatePresetPlacement)
        case other(JSON)
    }
}

extension Langfuse.UnstableCreateDashboardPlacementRequest.UnstableCreateWidgetPlacement.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.UnstableCreateDashboardPlacementRequest.UnstableCreateWidgetPlacement {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case widget
    }
}

extension Langfuse.UnstableCreateDashboardPlacementRequest.UnstableCreatePresetPlacement.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.UnstableCreateDashboardPlacementRequest.UnstableCreatePresetPlacement {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case preset
    }
}

extension Langfuse.UnstableCreateDashboardPlacementRequest {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("widget") {
                    return .unstableCreateWidgetPlacement(try Langfuse.UnstableCreateDashboardPlacementRequest.UnstableCreateWidgetPlacement.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("preset") {
                    return .unstableCreatePresetPlacement(try Langfuse.UnstableCreateDashboardPlacementRequest.UnstableCreatePresetPlacement.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unstableCreateWidgetPlacement(let value): try Langfuse.UnstableCreateDashboardPlacementRequest.UnstableCreateWidgetPlacement.coder.json(value)
                case .unstableCreatePresetPlacement(let value): try Langfuse.UnstableCreateDashboardPlacementRequest.UnstableCreatePresetPlacement.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Langfuse.UnstableCreateDashboardPlacementRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableCreateWidgetPlacement: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.UnstableCreateDashboardPlacementRequest.UnstableCreateWidgetPlacement.TypeValue
        @Named("widgetId")
        public var widgetId: String
        public var id: String?
        public var x: Int64?
        public var y: Int64?
        public var width: Int64?
        public var height: Int64?

        public init(widgetId: String, id: String? = nil, x: Int64? = nil, y: Int64? = nil, width: Int64? = nil, height: Int64? = nil) {
            self.widgetId = widgetId
            self.id = id
            self.x = x
            self.y = y
            self.width = width
            self.height = height
            self.type = .widget
        }

        private init(
            type: Langfuse.UnstableCreateDashboardPlacementRequest.UnstableCreateWidgetPlacement.TypeValue,
            widgetId: String,
            id: String?,
            x: Int64?,
            y: Int64?,
            width: Int64?,
            height: Int64?
        ) {
            self.type = type
            self.widgetId = widgetId
            self.id = id
            self.x = x
            self.y = y
            self.width = width
            self.height = height
        }
    }
}

extension Langfuse.UnstableCreateDashboardPlacementRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableCreatePresetPlacement: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.UnstableCreateDashboardPlacementRequest.UnstableCreatePresetPlacement.TypeValue
        @Named("presetId")
        public var presetId: String
        public var id: String?
        public var x: Int64?
        public var y: Int64?
        public var width: Int64?
        public var height: Int64?

        public init(presetId: String, id: String? = nil, x: Int64? = nil, y: Int64? = nil, width: Int64? = nil, height: Int64? = nil) {
            self.presetId = presetId
            self.id = id
            self.x = x
            self.y = y
            self.width = width
            self.height = height
            self.type = .preset
        }

        private init(
            type: Langfuse.UnstableCreateDashboardPlacementRequest.UnstableCreatePresetPlacement.TypeValue,
            presetId: String,
            id: String?,
            x: Int64?,
            y: Int64?,
            width: Int64?,
            height: Int64?
        ) {
            self.type = type
            self.presetId = presetId
            self.id = id
            self.x = x
            self.y = y
            self.width = width
            self.height = height
        }
    }
}
