import SwiftUI

extension View {
    func readingBlock(_ style: some ShapeStyle) -> some View {
        background(style, in: RoundedRectangle(cornerRadius: CornerRadius.medium))
    }
}
