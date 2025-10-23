//
//  LessonViewModel.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Class: Manages the "read" status for a lesson
//

import Foundation
import Combine

class LessonViewModel : ObservableObject {
    // MARK: - Properties
    let lessonName: String
    let engLessonName: String
    let pages: [LessonPage]

    // MARK: - State Properties
    @Published var currentPage = 0
    @Published var isTranslating = false
    @Published var isCompleted = false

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
            "Mark Lesson as Completed" :
            "Merkja kennslustund sem lokið"
    }

    // - MARK: Initializer
    init(lessonName: String, engLessonName: String, pages: [LessonPage]) {
        self.lessonName = lessonName
        self.engLessonName = engLessonName
        self.pages = pages
    }

    // - MARK: Methods
    func markAsCompleted() {
        // ---
        // TODO: Add persistence logic here
        // e.g., persistenceService.markLessonAsCompleted(topicID)
        // ---
        print("Lesson marked as read!")
        // self.isCompleted = true
    }
}
