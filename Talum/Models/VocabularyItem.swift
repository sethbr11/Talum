//
//  VocabularyItem.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Struct: holds Icelandic word, English translation
//

/// AI USAGE: Used only as a guideline to get started, but not for any of the final code

import Foundation

struct VocabularyItem: Identifiable {
    var id = UUID()
    let icelandic: String
    let english: String
}
