//
//  FlashcardDeckView.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Holds the main flashcard UI, next/prev buttons
//

import SwiftUI

struct FlashcardDeckView: View {
    let practiceOn: [VocabularyItem]
    var body: some View {
        VStack {
            FlashcardView(isFaceUp: true)
            HStack {
                Button(action: prevCard) {
                    Text("Prev")
                }
                Button(action: nextCard) {
                    Text("Next")
                }
            }
        }
        .padding()
    }
}

func prevCard() {}
func nextCard() {}

#Preview {
    FlashcardDeckView(practiceOn: LanguageDataService.instance.topics[0].vocabulary)
}
