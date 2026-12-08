// 060A68BF8978E18F3139FB308E31B823
public import Foundation

@available(iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 8.0, *)
public protocol TimelineSchedule {
    typealias Mode = TimelineScheduleMode
    
    associatedtype Entries : Sequence where Self.Entries.Element == Date
    
    func entries(from startDate: Date, mode: Self.Mode) -> Self.Entries
}

@available(iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 8.0, *)
public struct PeriodicTimelineSchedule : TimelineSchedule, Sendable {
    public struct Entries : Sequence, IteratorProtocol, Sendable {
        public mutating func next() -> Date? {
            assertUnimplemented()
        }
        
        @available(iOS 15.0, tvOS 15.0, watchOS 8.0, macOS 12.0, *)
        public typealias Element = Date
        
        @available(iOS 15.0, tvOS 15.0, watchOS 8.0, macOS 12.0, *)
        public typealias Iterator = PeriodicTimelineSchedule.Entries
    }
    
    public init(from startDate: Date, by interval: TimeInterval) {
        assertUnimplemented()
    }
    
    public func entries(from startDate: Date, mode: TimelineScheduleMode) -> PeriodicTimelineSchedule.Entries {
        assertUnimplemented()
    }
}

@available(iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 8.0, *)
extension TimelineSchedule where Self == PeriodicTimelineSchedule {
    @_alwaysEmitIntoClient public static func periodic(from startDate: Date, by interval: TimeInterval) -> PeriodicTimelineSchedule {
        .init(from: startDate, by: interval)
    }
}

@available(iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 8.0, *)
public struct EveryMinuteTimelineSchedule : TimelineSchedule, Sendable {
    public struct Entries : Sequence, IteratorProtocol, Sendable {
        static let zeroSecondComponents: DateComponents = { assertUnimplemented() }()
        
        init(startDate: Date) {
            assertUnimplemented()
        }
        
        public mutating func next() -> Date? {
            assertUnimplemented()
        }
        
        @available(iOS 15.0, tvOS 15.0, watchOS 8.0, macOS 12.0, *)
        public typealias Element = Date
        
        @available(iOS 15.0, tvOS 15.0, watchOS 8.0, macOS 12.0, *)
        public typealias Iterator = EveryMinuteTimelineSchedule.Entries
    }
    
    public init() {
        assertUnimplemented()
    }
    
    public func entries(from startDate: Date, mode: TimelineScheduleMode) -> EveryMinuteTimelineSchedule.Entries {
        assertUnimplemented()
    }
}

@available(iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 8.0, *)
extension TimelineSchedule where Self == EveryMinuteTimelineSchedule {
    @_alwaysEmitIntoClient public static var everyMinute: EveryMinuteTimelineSchedule {
        get { .init() }
    }
}

@available(iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 8.0, *)
public struct ExplicitTimelineSchedule<Entries> : TimelineSchedule where Entries : Sequence, Entries.Element == Date {
    public init(_ dates: Entries) {
        assertUnimplemented()
    }
    
    public func entries(from startDate: Date, mode: TimelineScheduleMode) -> Entries {
        assertUnimplemented()
    }
}

@available(*, unavailable)
extension ExplicitTimelineSchedule : Sendable {
}

@available(iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 8.0, *)
extension TimelineSchedule {
    @_alwaysEmitIntoClient public static func explicit<S>(_ dates: S) -> ExplicitTimelineSchedule<S> where Self == ExplicitTimelineSchedule<S>, S : Sequence, S.Element == Date {
        .init(dates)
    }
}

extension TimelineSchedule {
    func entries(within: DateInterval, mode: TimelineScheduleMode, limit: UInt?) -> [Date] {
        assertUnimplemented()
    }
    
    // $s7SwiftUI16TimelineSchedulePAAE7entries33_060A68BF8978E18F3139FB308E31B823LL6within4mode5limitQrSny10Foundation4DateVG_AA0cD4ModeOSuSgtF
    fileprivate func entries(within: Range<Date>, mode: TimelineScheduleMode, limit: UInt?) -> some Sequence<Date> {
        assertUnimplemented()
        return []
    }
    
    func nextEntry(after: Date, mode: TimelineScheduleMode, limit: UInt?) -> Date {
        assertUnimplemented()
    }
    
    func lazyEntries(within: Range<Date>, mode: TimelineScheduleMode, limit: UInt?) -> LazySequence<AnySequence<Date>> {
        assertUnimplemented()
    }
    
    func reduced<T : TimelineSchedule>(with: T) -> ReducedTimelineSchedule<Self, T> {
        assertUnimplemented()
    }
    
    fileprivate var legacyInvalidationConfiguration: ResolvableAttributeConfiguration? {
        assertUnimplemented()
    }
}

extension UInt {
    static var minimumTimelineScheduleLimit: UInt {
        return 60
    }
}

struct ReducedTimelineSchedule<T : TimelineSchedule, U : TimelineSchedule> {
    private let t1: T
    private let t2: U
}
