//
//  TopicDetailView.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//

/// AI USAGE: it did all the persistence, including binding vars and isShowingQuiz. Used AI to help with splitting buttons out to their separate structs and adding completed styling to each one, as well as figuring out NavigationLinks. Everything else was done without much assistance.

import SwiftUI

struct TopicDetailView: View {
    // - MARK: Properties
    let topic: Topic
    @StateObject private var persistence = PersistenceService.instance
    @State private var isShowingQuiz = false

    // - MARK: View
    var body: some View {
        let progress = persistence.getProgress(for: topic.id.uuidString)
        VStack(spacing: 20) {
            Text(topic.englishName)
                .font(.largeTitle)
                .fontWeight(.bold)
            LessonButton(
                topic: topic,
                isCompleted: progress.lessonCompleted
            )
            FlashcardsButton(
                topic: topic,
                isCompleted: progress.flashcardsCompleted
            )
            QuizButton(
                topic: topic,
                score: progress.quizScore,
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
    let topic: Topic
    let isCompleted: Bool
    var body: some View {
        NavigationLink {
            LessonView(topic: topic)
        } label: {
            HStack {
                Text("Start Lesson")
                Spacer()
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(isCompleted ? .white : .clear)
            }
            .font(.headline)
            .frame(maxWidth: .infinity)
            .padding()
            .background(isCompleted ? Color.green : Color.yellow)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
    }
}

struct FlashcardsButton: View {
    let topic: Topic
    let isCompleted: Bool
    var body: some View {
        NavigationLink {
            FlashcardDeckView(topic: topic)
        } label: {
            HStack {
                Text("Study Flashcards")
                Spacer()
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(isCompleted ? .white : .clear)
            }
            .font(.headline)
            .frame(maxWidth: .infinity)
            .padding()
            .background(isCompleted ? Color.green : Color.blue) // 4. Change color
            .foregroundColor(.white)
            .cornerRadius(10)
        }
    }
}

struct QuizButton: View {
    let topic: Topic
    let score: Double?
    @Binding var isShowingQuiz: Bool
    
    var body: some View {
        Button(action: {
            isShowingQuiz = true
        }) {
            HStack {
                Text("Take Quiz")
                Spacer()
                if let score = score {
                    Text(String(format: "%.0f%%", score * 100))
                        .bold()
                }
            }
            .font(.headline)
            .frame(maxWidth: .infinity)
            .padding()
            .background(score != nil ? Color.green : Color.orange)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
        .navigationDestination(isPresented: $isShowingQuiz) {
            QuizView(
                questions: topic.quiz,
                topicName: topic.englishName,
                isShowingQuiz: $isShowingQuiz,
                topicID: topic.id.uuidString
            )
        }
    }
}

#Preview {
    NavigationStack {
        TopicDetailView(topic: LanguageDataService.instance.topics[0])
    }
}
