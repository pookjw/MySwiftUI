public import Foundation

@available(macOS 10.15, iOS 13.0, macCatalyst 13.0, tvOS 26.0, *)
public struct __Archiving {
    public static func archivePackage(source: URL, destination: URL, envelopeVersion: __AssetBundleEnvelopeVersion, compressionLevel: Int? = nil, progress: Progress? = nil) throws {
        assertUnimplemented()
    }
    
    @available(*, deprecated, message: "will be removed")
    public static func unarchivePackage(source: URL, destination: URL) throws {
        assertUnimplemented()
    }
    
    public static func unarchivePackage(source: URL, destination: URL, withReport report: __REArchivalStats? = nil) throws {
        assertUnimplemented()
    }
    
    public enum ArchivingError : Error {
        case couldNotUnarchive
        case couldNotArchive
        
        public static func == (a: __Archiving.ArchivingError, b: __Archiving.ArchivingError) -> Bool {
            assertUnimplemented()
        }
        
        public func hash(into hasher: inout Hasher) {
            assertUnimplemented()
        }
        
        public var hashValue: Int {
            get {
                assertUnimplemented()
            }
        }
    }
    
    @unsafe class Operation {
        let handle: OpaquePointer
        
        init(from url: URL) {
            assertUnimplemented()
        }
        
        func archive(to url: URL) throws {
            assertUnimplemented()
        }
        
        func unarchive(to url: URL, withReport report: OpaquePointer?) throws {
            assertUnimplemented()
        }
        
        func set(compressStreams: Bool) {
            assertUnimplemented()
        }
        
        func set(compressionLevel: Int) {
            assertUnimplemented()
        }
        
        func set(envelopeVersion: __AssetBundleEnvelopeVersion) -> Bool {
            assertUnimplemented()
        }
        
        func set(progress: Progress) {
            assertUnimplemented()
        }
    }
}

@available(macOS 10.15, iOS 13.0, macCatalyst 13.0, tvOS 26.0, *)
extension __Archiving.ArchivingError : Equatable {}

@available(macOS 10.15, iOS 13.0, macCatalyst 13.0, tvOS 26.0, *)
extension __Archiving.ArchivingError : Hashable {}
