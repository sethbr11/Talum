//
//  TopicDetailView.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//

import SwiftUI

struct TopicDetailView: View {
    // - MARK: Properties
    let topic: Topic
    @State private var isShowingQuiz = false

    // - MARK: View
    var body: some View {
        VStack(spacing: 20) {
            Text(topic.englishName)
                .font(.largeTitle)
                .fontWeight(.bold)
            LessonButton(
                name: topic.name,
                engName: topic.englishName,
                content: topic.lessonPages
            )
            FlashcardsButton(words: topic.vocabulary)
            QuizButton(
                questions: topic.quiz,
                lessonName: topic.englishName,
                isShowingQuiz: $isShowingQuiz
            )
            Spacer()
        }
        .padding()
        .navigationTitle(topic.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

// - MARK: View-Specific Components
struct LessonButton: View {
    let name: String
    let engName: String
    let content: [LessonPage]
    var body: some View {
        NavigationLink {
            LessonView(lessonName: name, engLessonName: engName, pages: content)
        } label: {
            Text("Start Lesson")
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
        }
    }
}

struct FlashcardsButton: View {
    let words: [VocabularyItem]
    var body: some View {
        NavigationLink {
            FlashcardDeckView(practiceOn: words)
        } label: {
            Text("Study Flashcards")
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(10)
        }
    }
}

struct QuizButton: View {
    let questions: [QuizQuestion]
    let lessonName: String
    @Binding var isShowingQuiz: Bool
    
    var body: some View {
        Button(action: {
            isShowingQuiz = true
        }) {
            Text("Take Quiz")
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.orange)
                .foregroundColor(.white)
                .cornerRadius(10)
        }
        .navigationDestination(isPresented: $isShowingQuiz) {
            QuizView(
                questions: questions,
                topicName: lessonName,
                isShowingQuiz: $isShowingQuiz // Pass the binding down
            )
        }
    }
}

#Preview {
    NavigationStack {
        TopicDetailView(topic: LanguageDataService.instance.topics[0])
    }
}
