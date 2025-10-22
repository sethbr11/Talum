//
//  Topic.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Struct: holds topic name, lesson content, vocab list
//

import Foundation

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
