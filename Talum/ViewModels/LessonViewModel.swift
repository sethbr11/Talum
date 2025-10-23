//
//  LessonViewModel.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Class: Manages the "read" status for a lesson
//

/// AI USAGE: All lines that involve persistence. Also used for inspiration, but not for final code

import Foundation
import Combine

class LessonViewModel : ObservableObject {
    // MARK: - Properties
    private let topicID: String
    let lessonName: String
    let engLessonName: String
    let pages: [LessonPage]

    // MARK: - State Properties
    @Published var currentPage = 0
    @Published var isTranslating = false
    @Published var isCompleted: Bool

    // MARK: - Computed Properties
    var progress: Int {
        return currentPage + 1
    }
    var total: Int {
        return pages.count
    }
    var progressText: String {
        isTranslating ?
            "Page \(progress) of \(total)" :
            "Síða \(progress) af \(total)"
    }
    var swipingText: String {
        isTranslating ?
            "Swipe to go to the next page" :
            "Strjúktu til að fara á næstu síðu"
    }
    var completeButtonText: String {
        isTranslating ?
            (isCompleted ? "Mark as Incomplete" : "Mark as Completed") :
            (isCompleted ? "Merkja sem ólokið" : "Merkja sem lokið")
    }

    // - MARK: Initializer
    init(lessonName: String, engLessonName: String, pages: [LessonPage], topicID: String) {
        self.lessonName = lessonName
        self.engLessonName = engLessonName
        self.pages = pages
        self.topicID = topicID
        self.isCompleted = PersistenceService.instance.getProgress(for: topicID).lessonCompleted
    }

    // - MARK: Methods
    func markAsCompleted() {
        isCompleted.toggle()
        PersistenceService.instance.toggleLessonCompleted(for: topicID)
    }
}

