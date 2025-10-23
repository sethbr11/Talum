//
//  TopicListViewModel.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Class: Loads all topics, manages overall progress
//

import Foundation

class TopicListViewModel {
    // - MARK: Properties
    var topics: [Topic] = []

    // - MARK: Initializer
    init() {
        // Load topics
        self.topics = LanguageDataService.instance.topics
    }
}
