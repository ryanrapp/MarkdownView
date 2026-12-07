//
//  ListModifier.swift
//  MarkdownView
//
//  Created by Yanan Li on 2025/2/9.
//

import SwiftUI

extension View {
    nonisolated public func markdownListIndent(_ indent: CGFloat) -> some View {
        transformEnvironment(\.markdownRendererConfiguration) { configuration in
            configuration.listConfiguration.leadingIndentation = indent
        }
    }
    
    nonisolated public func markdownUnorderedListMarker(_ marker: some UnorderedListMarkerProtocol) -> some View {
        transformEnvironment(\.markdownRendererConfiguration) { configuration in
            configuration.listConfiguration.unorderedListMarker = AnyUnorderedListMarkerProtocol(marker)
        }
    }
    
    nonisolated public func markdownOrderedListMarker(_ marker: some OrderedListMarkerProtocol) -> some View {
        transformEnvironment(\.markdownRendererConfiguration) { configuration in
            configuration.listConfiguration.orderedListMarker = AnyOrderedListMarkerProtocol(marker)
        }
    }
    
    nonisolated public func markdownComponentSpacing(_ spacing: CGFloat) -> some View {
        transformEnvironment(\.markdownRendererConfiguration) { configuration in
            configuration.componentSpacing = spacing
        }
    }

    /// Sets the font size of the blank line between consecutive paragraphs.
    ///
    /// Consecutive paragraphs are drawn as one text, joined by a blank line, so a selection can span them. By default that line is as
    /// tall as the body text, which reads as double spacing; a small size (1–4 pt) gives a tighter paragraph gap while keeping the
    /// paragraphs one selectable text. The gap is this size's line height plus twice the view's `lineSpacing`.
    ///
    /// - Parameter fontSize: The blank line's font size, or nil for the body's size.
    nonisolated public func markdownParagraphSeparatorFontSize(_ fontSize: CGFloat?) -> some View {
        transformEnvironment(\.markdownRendererConfiguration) { configuration in
            configuration.paragraphSeparatorFontSize = fontSize
        }
    }
}
