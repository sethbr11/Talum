//
//  PersistenceService.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Handles saving/loading progress to/from UserDefaults
//  FIXME: Couldn't quite get this working where the app can close and it saves progress... why?
//

import Foundation
import SwiftUI
import Combine
import UIKit

class PersistenceService: ObservableObject {
    // - MARK: Singleton Properties
    static let instance = PersistenceService()
    private let appStorageKey = "TalumAppProgress"
    @Published var progressDict: [String: TopicProgress] = [:] {
        didSet {
            saveProgress()
        }
    }
    
    // - MARK: Initializer
    private init() {
        loadProgress()
        // An observer to call loadProgress() every time
        // the app becomes active (e.g., returning from background)
        addObservers()
    }

    // - MARK: Observer Methods (Trying to Get Persistence to Work, AI)
    private func addObservers() {
        // This handles resuming from the background
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(loadProgress),
            name: UIApplication.willEnterForegroundNotification,
            object: nil
        )
        
        // Force a save just before the app is killed.
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(saveProgress),
            name: UIApplication.willResignActiveNotification, // When app is backgrounded/terminated
            object: nil
        )
    }

    // - MARK: Public Getters and Setters
    func getProgress(for topicID: String) -> TopicProgress {
        return progressDict[topicID] ?? TopicProgress()
    }
    func toggleLessonCompleted(for topicID: String) {
        var progress = getProgress(for: topicID)
        progress.lessonCompleted.toggle()
        progressDict[topicID] = progress
    }
    func toggleFlashcardsCompleted(for topicID: String) {
        var progress = getProgress(for: topicID)
        progress.flashcardsCompleted.toggle()
        progressDict[topicID] = progress
    }
    func saveQuizScore(for topicID: String, score: Double) {
        var progress = getProgress(for: topicID)
        progress.quizScore = score
        progressDict[topicID] = progress
    }
    
    // - MARK: Private Methods
    // @objc makes it so the NotificationCenter can see it
    @objc private func saveProgress() {
        // Encode our dictionary to JSON data
        if let data = try? JSONEncoder().encode(progressDict) {
            // Save the raw Data, not a String
            UserDefaults.standard.set(data, forKey: appStorageKey)
            
            // Force UserDefaults to write to disk immediately
            UserDefaults.standard.synchronize()
            print("Progress Saved!")
        }
    }
    @objc private func loadProgress() {
        // Load the raw Data, not a String
        guard let data = UserDefaults.standard.data(forKey: appStorageKey) else {
            print("No progress found to load.")
            return
        }
        
        // Try to decode that JSON data back into our dictionary
        if let decodedData = try? JSONDecoder().decode([String: TopicProgress].self, from: data) {
            self.progressDict = decodedData
            print("Progress Loaded Successfully!")
        }
    }
}

