//
//  TopicProgress.swift
//  Talum
//
//  Created by Seth Brock on 10/22/25.
//

/// AI USAGE: This whole file was generated from AI as part of last-minute persistance attempts

import Foundation

struct TopicProgress: Codable, Equatable {
    var lessonCompleted: Bool = false
    var flashcardsCompleted: Bool = false
    var quizScore: Double? = nil // Stores the score, e.g., 0.9 for 90%
}
