//
//  TopicListViewModel.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Class: Loads all topics, manages overall progress
//

import Foundation

import Foundation

@Observable class TopicListViewModel {
    var topics: [Topic] = []
    
    init() {
        loadTopics()
    }
    
    func loadTopics() {
        self.topics = LanguageDataService.instance.topics
        
        // TODO: Load user progress
    }
}
