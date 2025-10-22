//
//  TopicDetailView.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//

import SwiftUI

struct TopicDetailView: View {
    let topic: Topic

    var body: some View {
        VStack(spacing: 20) {
            Text(topic.englishName)
                .font(.largeTitle)
                .fontWeight(.bold)
            LessonButton(name: topic.name, engName: topic.englishName, content: topic.lessonPages)
            FlashcardsButton(words: topic.vocabulary)
            QuizButton(questions: topic.quiz)
            Spacer()
        }
        .padding()
        .navigationTitle(topic.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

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
    var body: some View {
        NavigationLink {
            QuizView(quizOn: questions)
        } label: {
            Text("Take Quiz")
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.orange)
                .foregroundColor(.white)
                .cornerRadius(10)
        }
    }
}

#Preview {
    NavigationStack {
        TopicDetailView(topic: LanguageDataService.instance.topics[0])
    }
}
