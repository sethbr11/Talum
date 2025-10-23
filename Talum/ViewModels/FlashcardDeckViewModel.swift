//
//  FlashcardDeckViewModel.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Class: Manages the flashcard deck for a topic, handles shuffling, card flipping logic, and completion status
//

/// AI USAGE: All lines that involve persistence. Also used for inspiration, but not for final code

import Foundation
import Combine

class FlashcardDeckViewModel: ObservableObject {
    // - MARK: Properties
    private let topicID: String
    let shuffledCards: [VocabularyItem]
    @Published var currentIndex: Int = 0
    @Published var isCompleted: Bool = false
    
    // - MARK: Computed properties
    var totalCards: Int {
        shuffledCards.count
    }
    var cardNumber: Int {
        currentIndex + 1
    }
    var currentCard: VocabularyItem {
        return shuffledCards[currentIndex]
    }
    var isFirstCard: Bool {
        return currentIndex == 0
    }
    var isLastCard: Bool {
        return currentIndex == totalCards - 1
    }
    var completionButtonText: String {
        isCompleted ? "Mark as Incomplete" : "Mark as Completed"
    }
    
    // - MARK: Initializer
    init(vocabulary: [VocabularyItem], topicID: String) {
        self.shuffledCards = vocabulary.shuffled()
        self.topicID = topicID
        self.isCompleted = PersistenceService.instance.getProgress(for: topicID).flashcardsCompleted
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
    func toggleCompletion() {
        isCompleted.toggle()
        PersistenceService.instance.toggleFlashcardsCompleted(for: topicID)
    }
}
