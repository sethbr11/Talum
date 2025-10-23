//
//  QuizQuestion.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Struct: holds quiz question, options, correct answer
//

/// AI USAGE: Used only as a guideline to get started, but not for any of the final code

import Foundation

struct QuizQuestion: Identifiable {
    var id = UUID()
    let questionText: String
    let options: [String]? // If multiple choice
    let correctAnswer: String
    
    var questionType: QuestionType {
        return options == nil ? .fillInTheBlank : .multipleChoice
    }
    
    enum QuestionType {
        case multipleChoice
        case fillInTheBlank
    }
}
