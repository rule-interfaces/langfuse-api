import Coder_Macros
public import JSON
public import JSON_Macros

extension Langfuse {
    public enum UnstableDashboardPlacement: Hashable, Sendable, JSON.Coded {
        indirect case unstableWidgetPlacement(Langfuse.UnstableDashboardPlacement.UnstableWidgetPlacement)
        indirect case unstablePresetPlacement(Langfuse.UnstableDashboardPlacement.UnstablePresetPlacement)
        case other(JSON)
    }
}

extension Langfuse.UnstableDashboardPlacement.UnstableWidgetPlacement.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.UnstableDashboardPlacement.UnstableWidgetPlacement {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case widget
    }
}

extension Langfuse.UnstableDashboardPlacement.UnstablePresetPlacement.TypeValue {
    public var description: String { rawValue }
}

extension Langfuse.UnstableDashboardPlacement.UnstablePresetPlacement {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case preset
    }
}

extension Langfuse.UnstableDashboardPlacement {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("widget") { return .unstableWidgetPlacement(try Langfuse.UnstableDashboardPlacement.UnstableWidgetPlacement.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("preset") { return .unstablePresetPlacement(try Langfuse.UnstableDashboardPlacement.UnstablePresetPlacement.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unstableWidgetPlacement(let value): try Langfuse.UnstableDashboardPlacement.UnstableWidgetPlacement.coder.json(value)
                case .unstablePresetPlacement(let value): try Langfuse.UnstableDashboardPlacement.UnstablePresetPlacement.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Langfuse.UnstableDashboardPlacement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstableWidgetPlacement: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.UnstableDashboardPlacement.UnstableWidgetPlacement.TypeValue
        public var id: String
        @Named("widgetId")
        public var widgetId: String
        public var x: Int64
        public var y: Int64
        public var width: Int64
        public var height: Int64

        public init(id: String, widgetId: String, x: Int64, y: Int64, width: Int64, height: Int64) {
            self.id = id
            self.widgetId = widgetId
            self.x = x
            self.y = y
            self.width = width
            self.height = height
            self.type = .widget
        }

        private init(type: Langfuse.UnstableDashboardPlacement.UnstableWidgetPlacement.TypeValue, id: String, widgetId: String, x: Int64, y: Int64, width: Int64, height: Int64) {
            self.type = type
            self.id = id
            self.widgetId = widgetId
            self.x = x
            self.y = y
            self.width = width
            self.height = height
        }
    }
}

extension Langfuse.UnstableDashboardPlacement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstablePresetPlacement: Hashable, Sendable, JSON.Coded {
        public let type: Langfuse.UnstableDashboardPlacement.UnstablePresetPlacement.TypeValue
        public var id: String
        @Named("presetId")
        public var presetId: String
        public var x: Int64
        public var y: Int64
        public var width: Int64
        public var height: Int64

        public init(id: String, presetId: String, x: Int64, y: Int64, width: Int64, height: Int64) {
            self.id = id
            self.presetId = presetId
            self.x = x
            self.y = y
            self.width = width
            self.height = height
            self.type = .preset
        }

        private init(type: Langfuse.UnstableDashboardPlacement.UnstablePresetPlacement.TypeValue, id: String, presetId: String, x: Int64, y: Int64, width: Int64, height: Int64) {
            self.type = type
            self.id = id
            self.presetId = presetId
            self.x = x
            self.y = y
            self.width = width
            self.height = height
        }
    }
}
