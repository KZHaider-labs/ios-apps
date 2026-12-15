import Foundation
import SwiftData

/// Starting model. Rename it and add the app's own fields (every stored property needs a default).
@Model
final class Item {
    var name: String = ""
    var iconName: String = "star.fill"
    var colorName: String = "blue"
    var createdAt: Date = Date()

    init(draft: ItemDraft) {
        self.name = draft.name
        self.iconName = draft.iconName
        self.colorName = draft.colorName
        self.createdAt = Date()
    }

    func apply(_ draft: ItemDraft) {
        name = draft.name
        iconName = draft.iconName
        colorName = draft.colorName
    }
}
