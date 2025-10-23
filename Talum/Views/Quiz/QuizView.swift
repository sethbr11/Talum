//
//  QuizView.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Displays quiz questions and options
//

/// AI USAGE: a lot of help with the fill-in-the-blank view, with feedback on correct/incorrect answers, persistence, and button styling. Otherwise, just AI inspiration

import SwiftUI

struct QuizView: View {
    // - MARK: Properties
    @StateObject var viewModel: QuizViewModel
    @State private var fillInTheBlankGuess: String = ""
    @State private var navigateToDone: Bool = false
    @Binding var isShowingQuiz: Bool
    
    // - MARK: Explicit Initializer
    init(questions: [QuizQuestion], topicName: String, isShowingQuiz: Binding<Bool>, topicID: String) {
        _viewModel = StateObject(wrappedValue: QuizViewModel(
            questions: questions,
            topicName: topicName,
            topicID: topicID
        ))
        self._isShowingQuiz = isShowingQuiz
    }
    
    // - MARK: View
    var body: some View {
        VStack {
            ProgressBar(
                text: viewModel.progressText,
                progress: viewModel.progress,
                total: viewModel.total,
                onTop: true
            )
            Spacer()
            Text(viewModel.currentQuestion.questionText)
                .font(.title)
                .padding([.top, .bottom])
            
            if viewModel.currentQuestion.questionType == .multipleChoice {
                multipleChoiceView
            } else {
                fillInTheBlankView
            }
            Spacer()
            HStack {
                Spacer()
                NavigationButton(
                    direction: .previous,
                    isDisabled: viewModel.isFirstQuestion
                ) {
                    viewModel.prevQuestion()
                }
                Spacer()
                NavigationButton(
                    direction: .next,
                    isDisabled: !viewModel.currentIsAnswered
                ) {
                    if viewModel.isLastQuestion {
                        // Navigate to the QuizDoneView
                        navigateToDone = true
                    } else {
                        viewModel.nextQuestion()
                    }
                }
                Spacer()
            }
            .padding(.top)
        }
        .padding()
        .navigationDestination(isPresented: $navigateToDone) {
            QuizDoneView(
                title: viewModel.topicName,
                score: viewModel.score,
                total: viewModel.total,
                topicID: viewModel.topicID,
                isShowingQuiz: $isShowingQuiz,
            )
        }
        .onChange(of: viewModel.currentIndex) { updateLocalGuess() }
        .onAppear { updateLocalGuess() }
        .navigationTitle(viewModel.topicName)
    }
    
    // - MARK: View Sections
    private var multipleChoiceView: some View {
        VStack {
            ForEach(viewModel.currentQuestion.options ?? [], id: \.self) { option in
                let style = getButtonStyle(for: option)
                
                Button(action: { viewModel.submitGuess(option) }) {
                    HStack {
                        Text(option)
                            .font(.title2)
                            .frame(maxWidth: .infinity)
                        if let iconName = style.iconName {
                            Image(systemName: iconName)
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(style.backgroundColor)
                    .foregroundColor(style.foregroundColor)
                    .cornerRadius(10)
                }
                .disabled(viewModel.currentIsAnswered)
            }
        }
        .padding()
    }
    
    private var fillInTheBlankView: some View {
        VStack(spacing: 20) {
            let isAnswered = viewModel.currentIsAnswered
            let wasCorrect = viewModel.guessIsCorrect(viewModel.currentSelectedOption ?? "")
            
            TextField("Þitt svar (Your answer)", text: $fillInTheBlankGuess)
                .font(.title2)
                .padding()
                .background(Color(UIColor.systemGray6))
                .cornerRadius(10)
                .autocapitalization(.none)
                .disableAutocorrection(true)
                .disabled(isAnswered)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(isAnswered ? (wasCorrect ? .green : .red) : Color.clear, lineWidth: 2)
                )

            Button(action: {
                viewModel.submitGuess(fillInTheBlankGuess)
            }) {
                HStack {
                    Text("Submit")
                        .font(.headline)
                    if isAnswered {
                        Image(systemName: wasCorrect ? "checkmark.circle.fill" : "x.circle.fill")
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(isAnswered ? (wasCorrect ? .green : .red) : .blue)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            .disabled(isAnswered)
            
            if isAnswered && !wasCorrect {
                Text("Correct answer: \(viewModel.currentQuestion.correctAnswer)")
                    .font(.callout)
                    .foregroundColor(.red)
            }
        }
        .padding()
    }
    
    // - MARK: Helper Strucs and Methods
    private struct ButtonStyle {
        var backgroundColor: Color
        var foregroundColor: Color = .white
        var iconName: String? = nil
    }

    // Compute style for buttons based on state
    private func getButtonStyle(for option: String) -> ButtonStyle {
        guard viewModel.currentIsAnswered else {
            return ButtonStyle(backgroundColor: .blue)
        }

        let isSelectedAnswer = (option == viewModel.currentSelectedOption)
        let isCorrectAnswer = (option == viewModel.currentQuestion.correctAnswer)

        if isSelectedAnswer {
            if isCorrectAnswer {
                return ButtonStyle(
                    backgroundColor: .green,
                    iconName: "checkmark.circle.fill"
                )
            } else {
                return ButtonStyle(backgroundColor: .red, iconName: "x.circle.fill")
            }
        }
        
        if isCorrectAnswer {
            return ButtonStyle(backgroundColor: .green.opacity(0.5))
        }
        
        return ButtonStyle(backgroundColor: .gray)
    }
    
    private func updateLocalGuess() {
        fillInTheBlankGuess = viewModel.currentSelectedOption ?? ""
    }
}

#Preview {
    QuizView(
        questions: LanguageDataService.instance.topics[0].quiz,
        topicName: LanguageDataService.instance.topics[0].englishName,
        isShowingQuiz: .constant(true),
        topicID: "preview-id"
    )
}
