//
//  Topic.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Struct: holds topic name, lesson content, vocab list
//

/// AI USAGE: Used only as a guideline to get started, but not for any of the final code

import Foundation

struct Topic: Identifiable {
    var id = UUID()
    let name: String
    let englishName: String
    let lessonDescription: String
    let lessonPages: [LessonPage]
    let vocabulary: [VocabularyItem]
    let quiz: [QuizQuestion]
}
