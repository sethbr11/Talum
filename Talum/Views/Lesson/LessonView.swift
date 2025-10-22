//
//  LessonView.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Displays the lesson text
//

import SwiftUI

struct LessonView: View {
    let pages: [LessonPage]
    @State private var currentPage = 0
    
    var body: some View {
        VStack {
            TabView(selection: $currentPage) {
                ForEach(pages.indices, id: \.self) { index in
                    let page = pages[index]
                    VStack(alignment: .leading, spacing: 20) {
                        Text(page.title)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        ScrollView {
                            Text(page.content)
                                .font(.body)
                        }
                        
                        Spacer()
                    }
                    .padding()
                    .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .automatic))
            Button(action: {
                // ---
                // TODO: Add persistence logic here
                // e.g., viewModel.markLessonAsRead(topicID)
                // ---
                print("Lesson marked as read!")
            }) {
                Text("Mark Lesson as Read")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .padding()
        }
        .navigationTitle("Lesson")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    let samplePages = [
        LessonPage(title: "Page 1", content: "This is the first page of the lesson."),
        LessonPage(title: "Page 2", content: "This is the second page, you swiped to see it.")
    ]
    
    return NavigationStack {
        LessonView(pages: samplePages)
    }
}
