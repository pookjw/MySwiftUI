// 4C7BFA5AD6BD475A851576C1E81336DF
internal import CoreGraphics
internal import Foundation

protocol TextAttachment {
    var ascent: CGFloat { get }
    var descent: CGFloat { get }
    var length: CGFloat { get }
    var customAttributes: Text.CustomAttributes { get }
    func draw(with bounds: Text.Layout.TypographicBounds, in context: inout GraphicsContext)
}

fileprivate struct LineAttachment : TextAttachment {
    let line: Text.Layout.Line
    let bounds: Text.Layout.TypographicBounds
    
    var ascent: CGFloat {
        assertUnimplemented()
    }
    
    var descent: CGFloat {
        assertUnimplemented()
    }
    
    var length: CGFloat {
        assertUnimplemented()
    }
    
    var customAttributes: Text.CustomAttributes {
        assertUnimplemented()
    }
    
    func draw(with bounds: Text.Layout.TypographicBounds, in context: inout GraphicsContext) {
        assertUnimplemented()
    }
}

extension Text {
    func resolveAttributedStringAndProperties(
        in environment: EnvironmentValues,
        includeDefaultAttributes: Bool,
        options: Text.ResolveOptions,
        idiom: AnyInterfaceIdiom?
    ) -> (NSMutableAttributedString?, Text.ResolvedProperties) {
        // <+192>
        var resolved = Text.Resolved()
        resolved.includeDefaultAttributes = includeDefaultAttributes
        resolved.idiom = idiom
        
        var typesettingConfiguration = environment.typesettingConfiguration
        
        switch self.storage {
        case .verbatim(_):
            // <+484>
            break
        case .anyTextStorage(let storage):
            if storage.allowsTypesettingLanguage() {
                // <+484>
            } else {
                // <+428>
                typesettingConfiguration.language = TypesettingLanguage.automatic
                // <+484>
            }
        }
        
        // <+484>
        resolved.style.typesettingConfiguration = typesettingConfiguration
        
        // <+516>
        if options.contains([.allowsKeyColors, .allowsTextSuffix]) {
            // <+532>
            switch environment.textSuffix {
            case .truncated(_, let styles):
                // <+700>
                if !styles.isEmpty {
                    resolved.properties.styles = styles
                    resolved.properties.features = [.keyColor]
                }
            case .alwaysVisible(_, let styles):
                // <+700>
                if !styles.isEmpty {
                    resolved.properties.styles = styles
                    resolved.properties.features = [.keyColor]
                }
            case .none:
                // <+748>
                break
            }
        } else {
            // <+752>
        }
        
        self.resolve(into: &resolved, in: environment, with: options)
        
        // <+784>
        if let attributedString = resolved.attributedString {
            resolved.properties.markParagraphBoundary(
                at: attributedString.length,
                in: attributedString,
                environment: environment
            )
        }
        
        resolved.properties.suffix = .none
        
        // <+940>
        if options.contains(.allowsTextSuffix) {
            switch environment.textSuffix {
            case .truncated(let lines, let styles):
                // <+1180>
                resolved.properties.suffix = .truncated(lines, styles)
            case .alwaysVisible(let line, let styles):
                // <+1016>
                let length: Int
                if let attributedString = resolved.attributedString {
                    length = attributedString.length
                } else {
                    length = 0
                }
                
                // <+1232>
                let attachment = ConcreteCustomTextAttachment(
                    attachment: LineAttachment(line: line, bounds: line.typographicBounds)
                )
                
                let attributes: [NSAttributedString.Key: Any]?
                if length < 1 {
                    // <+1672>
                    attributes = [:]
                } else if let attributedString = resolved.attributedString {
                    // <+1568>
                    attributes = unsafe attributedString.attributes(at: length &- 1, effectiveRange: nil)
                } else {
                    attributes = nil
                }
                
                if
                    let attributes,
                    let attributedString = resolved.attributedString
                {
                    // <+1696>
                    let other = attachment.nsAttributedString(with: attributes)
                    attributedString.append(other)
                }
                
                // <+1744>
                resolved.properties.customAttachments.characterIndices.append(length)
                resolved.properties.suffix = .alwaysVisible(line, styles)
            case .none:
                // <+1216>
                break
            }
        }
        
        // <+1872>
        guard
            let attributedString = resolved.attributedString,
            !(attributedString.length <= 0)
        else {
            return (resolved.attributedString, resolved.properties)
        }
        
        // <+1900>
        var schedule: (any TimelineSchedule)? = nil
        
        unsafe attributedString.enumerateAttribute(
            .resolvableTextSegment,
            in: NSRange(location: 0, length: attributedString.length),
            options: []
        ) { value, range, _ in
            // $sSo25NSMutableAttributedStringC7SwiftUIE21resolveUpdateSchedule11recalculateAC08TimelineH0_pSgSb_tFyypSg_So8_NSRangeVSpy10ObjectiveC8ObjCBoolVGtXEfU_TA.17
            guard let casted = value as? ResolvableTextSegmentAttribute.Value else {
                return
            }
            
            guard let attribute = unsafe attributedString.attribute(
                casted.resolvableAttributeKey,
                at: range.location,
                effectiveRange: nil
            ) else {
                return
            }
            
            // <+456>
            guard let casted = attribute as? (any ResolvableStringAttribute) else {
                return
            }
            
            guard let _schedule = schedule else {
                if let __schedule = casted.schedule {
                    schedule = __schedule
                }
                
                return
            }
            
            schedule = casted.reduceSchedule(with: _schedule)
        }
        
        attributedString.setUpdateSchedule(schedule)
        
        return (attributedString, resolved.properties)
    }
}

class AnyCustomTextAttachment {
    var descent: CGFloat {
        assertUnimplemented()
    }
    
    var ascent: CGFloat {
        assertUnimplemented()
    }
    
    var length: CGFloat {
        assertUnimplemented()
    }
    
    var customAttributes: Text.CustomAttributes {
        assertUnimplemented()
    }
    
    func draw(with bounds: Text.Layout.TypographicBounds, in context: inout GraphicsContext) {
        assertUnimplemented()
    }
    
    init() {}
    
    final func nsAttributedString(with attributes: [NSAttributedString.Key: Any]) -> NSAttributedString {
        assertUnimplemented()
    }
}

fileprivate final class ConcreteCustomTextAttachment<T :TextAttachment> : AnyCustomTextAttachment {
    private let attachment: T
    
    init(attachment: T) {
        self.attachment = attachment
        super.init()
    }
    
    override var descent: CGFloat {
        assertUnimplemented()
    }
    
    override var ascent: CGFloat {
        assertUnimplemented()
    }
    
    override var length: CGFloat {
        assertUnimplemented()
    }
    
    override var customAttributes: Text.CustomAttributes {
        assertUnimplemented()
    }
    
    override func draw(with bounds: Text.Layout.TypographicBounds, in context: inout GraphicsContext) {
        assertUnimplemented()
    }
}
