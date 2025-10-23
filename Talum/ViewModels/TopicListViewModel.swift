//
//  TopicListViewModel.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Class: Loads all topics, manages overall progress
//

import Foundation

import Foundation

class TopicListViewModel {
    // - MARK: Properties
    var topics: [Topic] = []

    // - MARK: Initializer
    init() {
        loadTopics()
    }

    // - MARK: Methods
    func loadTopics() {
        self.topics = LanguageDataService.instance.topics
        
        // TODO: Load user progress
    }
}
