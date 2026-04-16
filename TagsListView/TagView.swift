//
//  GenericTagView.swift
//  DomestiCR Pro
//
//  Created by Bandan.K on 09/10/25.
//

import SwiftUI

/// GenericTagView(
///     items: services,
///     titleProvider: { $0.name ?? "" },
///     font: UIFont.systemFont(ofSize: 16),
///     selectedColor: .indigo,
///     unselectedColor: .gray,
///     selectedIDs: $selectedIDs
/// )
struct GenericTagView<T: Identifiable & Hashable>: View {
    let items: [T]
    let titleProvider: (T) -> String
    let font: UIFont
    let selectedColor: Color
    let unselectedColor: Color

    @Binding var selectedIDs: Set<T.ID>
    @State private var tagRows: [[T]] = []

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            ForEach(tagRows, id: \.self) { rows in
                HStack(spacing: 6) {
                    ForEach(rows) { row in
                        textStack(row: row)
                    }
                }
                .frame(height: 28)
                .padding(.bottom, 10)
            }
        }
        .onAppear {
            calculateRows(for: UIScreen.screenWidth - 40)
        }
    }

    private func textStack(row: T) -> some View {
        let isSelected = selectedIDs.contains(row.id)
        return HStack(spacing: 6) {
            Text(titleProvider(row))
                .font(Font(font))
                .foregroundColor(isSelected ? .white : .primary)
        }
        .padding(.leading, 14)
        .padding(.trailing, 14)
        .padding(.vertical, 8)
        .background(
            Capsule()
                .fill(isSelected ? selectedColor : unselectedColor.opacity(0.3))
        )
        .onTapGesture {
            toggleSelection(for: row.id)
        }
    }

    private func toggleSelection(for id: T.ID) {
        if selectedIDs.contains(id) {
            selectedIDs.remove(id)
        } else {
            selectedIDs.insert(id)
        }
    }

    private func calculateRows(for availableWidth: CGFloat) {
        tagRows = []
        var currentRow: [T] = []
        var currentRowWidth: CGFloat = 0

        for item in items {
            let title = titleProvider(item)
            let tagWidth = title.calculateWidth(usingFont: font) + 16

            if currentRowWidth + tagWidth <= availableWidth {
                currentRow.append(item)
                currentRowWidth += tagWidth
            } else {
                if !currentRow.isEmpty {
                    tagRows.append(currentRow)
                }
                currentRow = [item]
                currentRowWidth = tagWidth
            }
        }
        if !currentRow.isEmpty {
            tagRows.append(currentRow)
        }
    }
}

extension String {
    func calculateWidth(usingFont font: UIFont) -> CGFloat {
        let textWidth = (self as NSString).size(withAttributes: [.font: font]).width
        return textWidth + 24
    }
}
