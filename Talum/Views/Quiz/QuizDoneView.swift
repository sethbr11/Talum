//
//  QuizDoneView.swift
//  Talum
//
//  Created by Seth Brock on 10/22/25.
//

import SwiftUI

struct QuizDoneView: View {
    @StateObject var viewModel: QuizDoneViewModel
    @Binding var isShowingQuiz: Bool
    
    init(title: String, score: Int, total: Int, isShowingQuiz: Binding<Bool>) {
        _viewModel = StateObject(wrappedValue: QuizDoneViewModel(
            title: title,
            score: score,
            total: total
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
    }
}

#Preview {
    QuizDoneView(
        title: "Beginning Icelandic",
        score: 1,
        total: 20,
        isShowingQuiz: .constant(true)
    )
}
