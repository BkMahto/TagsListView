//
//  ContentViewModel.swift
//  TagsListView
//
//  Created by Bandan.K on 07/10/25.
//

import Combine
import SwiftUI

extension UIScreen {
    static let screenWidth = UIScreen.main.bounds.width
}

extension String {
    func getSize() -> CGFloat {
        let font = UIFont.systemFont(ofSize: 16)
        let attributes = [NSAttributedString.Key.font: font]
        let size = (self as NSString).size(withAttributes: attributes)
        return size.width
    }
}

struct Tag: Identifiable, Hashable {
    var id = UUID().uuidString
    var name: String
    var size: CGFloat = 0
    var isSelected: Bool = false
}

class ContentViewModel: ObservableObject {

    @Published var rows: [[Tag]] = []
    @Published var tags: [Tag] = [
        Tag(name: "XCode"),
        Tag(name: "iOS"),
        Tag(name: "iOS App Development"),
        Tag(name: "Swift"),
        Tag(name: "SwiftUI"),
    ]
    @Published var tagText = ""
    @Published var selectedTagIDs: Set<String> = []

    init() {
        getTags()
    }

    func getTags() {
        var rows: [[Tag]] = []
        var currentRow: [Tag] = []

        var totalWidth: CGFloat = 0

        let screenWidth = UIScreen.screenWidth - 10
        let tagSpaceing: CGFloat = 14 /*Leading Padding*/ + 30 /*Trailing Padding*/ + 6 + 6 /*Leading & Trailing 6, 6 Spacing*/

        if !tags.isEmpty {

            for index in 0..<tags.count {
                self.tags[index].size = tags[index].name.getSize()
            }

            tags.forEach { tag in
                totalWidth += (tag.size + tagSpaceing)
                if totalWidth > screenWidth {
                    totalWidth = (tag.size + tagSpaceing)
                    rows.append(currentRow)
                    currentRow.removeAll()
                    currentRow.append(tag)
                } else {
                    currentRow.append(tag)
                }
            }

            if !currentRow.isEmpty {
                rows.append(currentRow)
                currentRow.removeAll()
            }
            self.rows = rows
        } else {
            self.rows = []
        }
    }

    func toggleSelection(for tag: Tag) {
        if selectedTagIDs.contains(tag.id) {
            selectedTagIDs.remove(tag.id)
        } else {
            selectedTagIDs.insert(tag.id)
        }
        // No layout change needed, but if you want chips to reflow on selection-based size changes, call getTags().
    }

    func addTag() {
        let trimmed = tagText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        let new = Tag(name: trimmed)
        tags.append(new)
        tagText = ""
        getTags()
    }

    func removeTag(by id: String) {
        tags = tags.filter { $0.id != id }
        getTags()
    }
}

