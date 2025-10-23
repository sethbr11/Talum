//
//  QuizDoneView.swift
//  Talum
//
//  Created by Seth Brock on 10/22/25.
//

/// AI USAGE: Some inspiration for layout and refactoring other files to get necessary information here. Definitely helped with navigation logic. All else was done largely unassisted.

import SwiftUI

struct QuizDoneView: View {
    @StateObject var viewModel: QuizDoneViewModel
    @Binding var isShowingQuiz: Bool
    
    init(title: String, score: Int, total: Int, topicID: String, isShowingQuiz: Binding<Bool>) {
        _viewModel = StateObject(wrappedValue: QuizDoneViewModel(
            title: title,
            score: score,
            total: total,
            topicID: topicID
        ))
        self._isShowingQuiz = isShowingQuiz
    }
    
    var body: some View {
        VStack() {
            Text(viewModel.lessonTitle)
                .padding(.top)
            Spacer()
            Spacer()
            Text(viewModel.scoreText)
                .font(.title)
            Text(viewModel.evalText)
                .font(.title2)
                .foregroundStyle(.secondary)
            Spacer()
            Button("Go back to the lesson") {
                isShowingQuiz = false
            }
            .font(.headline)
            .padding()
            Spacer()
            Spacer()
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            viewModel.saveScore()
        }
    }
}

#Preview {
    QuizDoneView(
        title: "Beginning Icelandic",
        score: 1,
        total: 20,
        topicID: "preview-id",
        isShowingQuiz: .constant(true)
    )
}

