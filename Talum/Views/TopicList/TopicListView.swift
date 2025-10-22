//
//  TopicListView.swift
//  Talum
//
//  Created by Seth Brock on 10/7/25.
//  The main screen showing all topics
//

import SwiftUI

struct TopicListView: View {
    @State private var viewModel = TopicListViewModel()
    var body: some View {
        NavigationStack {
            VStack {
                ForEach(viewModel.topics, id: \.id) { topic in
                    NavigationLink {
                        TopicDetailView(topic: topic)
                    } label: {
                        TopicView(
                            name: topic.name,
                            englishName: topic.englishName,
                            description: topic.lessonDescription
                        )
                    }
                }
            }
            .padding()
            .navigationTitle("Talum")
        }
    }
}

#Preview {
    TopicListView()
}

#Preview {
    TopicListView()
}
