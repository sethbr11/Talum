//
//  FlashcardsView.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Represents a single flipping card, handles animation
//

/// AI USAGE: Animation help provided by AI. Everything else was done without AI.

import SwiftUI

struct FlashcardView: View {
    // - MARK: Properties
    let flashcard: VocabularyItem
    @State private var isFaceUp: Bool = true
    @State private var rotation: Double = 0

    // - MARK: View
    var body: some View {
        ZStack {
            // --- FRONT VIEW ---
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .foregroundStyle(Color(red: 204/255, green: 247/255, blue: 255/255))
                RoundedRectangle(cornerRadius: 10).stroke()
                VStack{
                    Text("Íslenskú")
                        .font(.title2)
                        .bold()
                        .padding()
                    Spacer()
                    Text(flashcard.icelandic)
                        .font(.largeTitle)
                    Spacer()
                }
            }
            .opacity(isFaceUp ? 1 : 0) // Show only when face up
            
            // --- BACK VIEW ---
            ZStack {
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
            // Pre-rotate the back view so it's facing away
            .rotation3DEffect(
                .degrees(180),
                axis: (x: 0.0, y: 1.0, z: 0.0)
            )
            .opacity(isFaceUp ? 0 : 1) // Show only when face down
        }
        // Apply the main rotation to the whole card
        .rotation3DEffect(
            .degrees(rotation),
            axis: (x: 0.0, y: 1.0, z: 0.0)
        )
        .foregroundStyle(.black)
        .onTapGesture {
            // Animate the rotation
            withAnimation(.easeInOut(duration: 0.5)) {
                rotation += 180
            }
            
            // Swap the content *halfway* through the animation
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                isFaceUp.toggle()
            }
        }
    }
}

#Preview {
    HStack {
        FlashcardView(flashcard: LanguageDataService.instance.topics[0].vocabulary[0])
    }
    .padding()
}
