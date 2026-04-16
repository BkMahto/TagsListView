//
//  ContentView.swift
//  TagsListView
//
//  Created by Bandan.K on 07/10/25.
//

import SwiftUI

struct ContentView: View {

    @StateObject var viewModel = ContentViewModel()

    var body: some View {
        ScrollView {
            VStack {
                Rectangle()
                GenericTagView(
                    items: viewModel.tags,
                    titleProvider: { $0.name },
                    font: UIFont.systemFont(ofSize: 16),
                    selectedColor: Color.accentColor,
                    unselectedColor: Color.gray,
                    selectedIDs: $viewModel.selectedTagIDs)
                .padding()
                Rectangle()

                VStack(alignment: .leading, spacing: 4) {
                    ForEach(viewModel.rows, id: \.self) { rows in
                        HStack(spacing: 6) {
                            ForEach(rows) { row in
                                let isSelected = viewModel.selectedTagIDs.contains(row.id)
                                HStack(spacing: 6) {
                                    Text(row.name)
                                        .font(.system(size: 16))
                                        .foregroundColor(isSelected ? .white : .primary)
                                    if isSelected {
                                        Image(systemName: "checkmark.circle.fill")
                                            .foregroundColor(.white)
                                    }
                                }
                                .padding(.leading, 14)
                                .padding(.trailing, 14)
                                .padding(.vertical, 8)
                                .background(
                                    Capsule()
                                        .fill(isSelected ? Color.accentColor : Color.gray.opacity(0.3))
                                )
                                .onTapGesture {
                                    viewModel.toggleSelection(for: row)
                                }
                            }
                        }
                        .frame(height: 28)
                        .padding(.bottom, 10)
                    }
                }
                .padding(10)
                Rectangle()
                Spacer()
            }
        }
    }
}

#Preview {
    ContentView()
}
