//
//  QuizQuestion.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Struct: holds quiz question, options, correct answer
//

import Foundation

import Foundation

struct QuizQuestion: Identifiable {
    var id = UUID()
    let questionText: String
    let options: [String]? // If multiple choice
    let correctAnswer: String
    
    // Calculated var attribute
    var questionType: QuestionType {
        return options == nil ? .fillInTheBlank : .multipleChoice
    }
    
    enum QuestionType {
        case multipleChoice
        case fillInTheBlank
    }
}
