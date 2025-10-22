//
//  LessonPage.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//

import Foundation

struct LessonPage: Identifiable {
    let id = UUID()
    let title: String
    let englishTitle: String
    let content: String
    let englishContent: String
}
