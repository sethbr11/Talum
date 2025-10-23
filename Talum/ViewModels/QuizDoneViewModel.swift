//
//  QuizDoneViewModel.swift
//  Talum
//
//  Created by Seth Brock on 10/22/25.
//

/// AI USAGE: All lines that involve persistence. Also used for inspiration, but not for final code

import Foundation
import Combine

class QuizDoneViewModel: ObservableObject {
    // - MARK: Properties
    let lessonTitle: String
    let quizScore: Int
    let totalQuestions: Int
    private let topicID: String
    
    // - MARK: Computed Properties
    var evalText: String {
        guard totalQuestions > 0 else { return "No questions." }
        let grade = Double(quizScore) / Double(totalQuestions)
        switch grade {
            case 0.9...:
                return "Amazing Job!"
            case 0.8...:
                return "Good Job!"
            case 0.7...:
                return "Getting There!"
            default:
                return "Keep on Practicing!"
        }
    }
    var scoreText: String {
        "You scored \(quizScore) out of \(totalQuestions)"
    }
    
    // - MARK: Initializer
    init(title: String, score: Int, total: Int, topicID: String) {
        self.lessonTitle = title
        self.quizScore = score
        self.totalQuestions = total
        self.topicID = topicID
    }
    
    // - MARK: Methods
    func saveScore() {
        let percentage = totalQuestions > 0 ? Double(quizScore) / Double(totalQuestions) : 0
        PersistenceService.instance.saveQuizScore(for: topicID, score: percentage)
    }
}

