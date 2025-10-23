//
//  TopicListView.swift
//  Talum
//
//  Created by Seth Brock on 10/7/25.
//  The main screen showing all topics
//

/// AI USAGE: None on this page. Maybe got some help with the ForEach implementation.

import SwiftUI

struct TopicListView: View {
    // - MARK: ViewModel
    @State private var viewModel = TopicListViewModel()
    
    // - MARK: View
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
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    TopicListView()
}
