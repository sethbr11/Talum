//
//  TopicProgress.swift
//  Talum
//
//  Created by Seth Brock on 10/22/25.
//

import Foundation

struct TopicProgress: Codable, Equatable {
    var lessonCompleted: Bool = false
    var flashcardsCompleted: Bool = false
    var quizScore: Double? = nil // Stores the score, e.g., 0.9 for 90%
}
