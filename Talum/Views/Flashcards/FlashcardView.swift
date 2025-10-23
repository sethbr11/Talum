//
//  FlashcardsView.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Represents a single flipping card, handles animation
//

import SwiftUI

struct FlashcardView: View {
    // - MARK: Properties
    let flashcard: VocabularyItem
    @State private var isFaceUp: Bool = true

    // - MARK: View
    var body: some View {
        ZStack {
            if isFaceUp {
                RoundedRectangle(cornerRadius: 10)
                    .foregroundStyle(Color(red: 204/255, green: 247/255, blue: 255/255))
                RoundedRectangle(cornerRadius: 10).stroke()
                VStack{
                    Text("Islenskú")
                        .font(.title2)
                        .bold()
                        .padding()
                    Spacer()
                    Text(flashcard.icelandic)
                        .font(.largeTitle)
                    Spacer()
                }
            }
            else {
                RoundedRectangle(cornerRadius: 10)
                    .foregroundStyle(Color(red: 255/255, green: 255/255, blue: 197/255))
                RoundedRectangle(cornerRadius: 10)
                    .stroke()
                VStack{
                    Text("English")
                        .font(.title2)
                        .bold()
                        .padding()
                    Spacer()
                    Text(flashcard.english)
                        .font(.largeTitle)
                    Spacer()
                }
            }
        }
        .foregroundStyle(.black)
        .onTapGesture {
            isFaceUp = !isFaceUp
        }
    }
}

#Preview {
    HStack {
        FlashcardView(flashcard: LanguageDataService.instance.topics[0].vocabulary[0])
    }
    .padding()
}
