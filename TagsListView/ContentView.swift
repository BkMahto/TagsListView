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
        VStack {
            /*Text("Enter Tag Here:")
                .padding()
            Menu("Service Type") {
                ForEach(viewModel.tags, id: \.id) { tag in
                    Button {
                        viewModel.toggleSelection(for: tag)
                    } label: {
                        HStack {
                            Text(tag.name)
                            Spacer()
                            if viewModel.selectedTagIDs.contains(tag.id) {
                                Image(systemName: "checkmark")
                            }
                        }
                    }
                }
            }*/
            TagView()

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
            .padding(24)
            Spacer()
        }
    }
}

#Preview {
    ContentView()
}
