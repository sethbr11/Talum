//
//  VocabularyItem.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Struct: holds Icelandic word, English translation
//

import Foundation

struct VocabularyItem: Identifiable {
    var id = UUID()
    let icelandic: String
    let english: String
}
