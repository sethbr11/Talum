//
//  FlashcardDeckViewModel.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Class: Manages the flashcard deck for a topic, handles shuffling, card flipping logic, and completion status
//

import Foundation
import Combine

class FlashcardDeckViewModel : ObservableObject {
    // - MARK: Properties
    @Published var currentIndex: Int = 0
    let shuffledCards: [VocabularyItem]
    let totalCards: Int
    
    // - MARK: Calculated properties
    var cardNumber: Int {
        return currentIndex + 1
    }
    var isFirstCard: Bool {
        return currentIndex == 0
    }
    var isLastCard: Bool {
        return currentIndex == shuffledCards.count - 1
    }
    var currentCard: VocabularyItem {
        return shuffledCards[currentIndex]
    }
    
    // - MARK: Initializer
    init(vocabulary: [VocabularyItem]) {
        self.shuffledCards = vocabulary.shuffled()
        self.totalCards = vocabulary.count
    }
    
    // - MARK: Methods
    func nextCard() {
        if !isLastCard {
            currentIndex += 1
        }
    }
    
    func prevCard() {
        if !isFirstCard {
            currentIndex -= 1
        }
    }
}
