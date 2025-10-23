//
//  QuizViewModel.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Class: Manages quiz logic, scoring, and high scores
//

/// AI USAGE: All lines that help with persisting user answers (selectedOptions, questionsAreAnswered, etc.). Also used for inspiration, but not for final code

import Foundation
import Combine

class QuizViewModel : ObservableObject {
    // - MARK: Properties
    let quizQuestions: [QuizQuestion]
    let total: Int
    let topicName: String
    let topicID: String
    
    // - MARK: Stateful Properties
    @Published var currentIndex: Int = 0
    @Published var score: Int = 0
    @Published var selectedOptions: [String?]
    @Published var questionsAreAnswered: [Bool]
    
    // - MARK: Calculated properties
    var isFirstQuestion: Bool {
        return currentIndex == 0
    }
    var isLastQuestion: Bool {
        return currentIndex == quizQuestions.count - 1
    }
    var currentQuestion: QuizQuestion {
        return quizQuestions[currentIndex]
    }
    var currentSelectedOption: String? {
        return selectedOptions[currentIndex]
    }
    var currentIsAnswered: Bool {
        return questionsAreAnswered[currentIndex]
    }
    var progress: Int {
        return currentIndex + 1
    }
    var progressText: String {
        "Question \(progress) of \(total)"
    }
    
    // - MARK: Initializer
    init(questions: [QuizQuestion], topicName: String, topicID: String) {
        self.quizQuestions = questions
        self.total = questions.count
        self.topicName = topicName
        self.topicID = topicID
        self.selectedOptions = [String?](repeating: nil, count: questions.count)
        self.questionsAreAnswered = [Bool](repeating: false, count: questions.count)
    }
    
    // - MARK: Methods
    func submitGuess(_ option: String) {
        guard !questionsAreAnswered[currentIndex] else { return }
        
        questionsAreAnswered[currentIndex] = true
        selectedOptions[currentIndex] = option
        
        if guessIsCorrect(option) {
            incrementScore()
        }
    }
    func guessIsCorrect(_ guess: String) -> Bool {
        let formattedGuess = guess.trimmingCharacters(in: .whitespacesAndNewlines)
        let formattedAnswer = quizQuestions[currentIndex].correctAnswer.trimmingCharacters(in: .whitespacesAndNewlines)
        
        return formattedGuess.caseInsensitiveCompare(formattedAnswer) == .orderedSame
    }
    func incrementScore() {
        score += 1
    }
    func nextQuestion() {
        if !isLastQuestion {
            currentIndex += 1
        }
    }
    func prevQuestion() {
        if !isFirstQuestion {
            currentIndex -= 1
        }
    }
}
