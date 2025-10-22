//
//  FlashcardsView.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Represents a single flipping card, handles animation
//

import SwiftUI

struct FlashcardView: View {
    var isFaceUp: Bool
    var body: some View {
        ZStack {
            if isFaceUp {
                RoundedRectangle(cornerRadius: 10).fill(.black)
                RoundedRectangle(cornerRadius: 10).stroke()
                Text("Front")
            }
            else {
                RoundedRectangle(cornerRadius: 10)
                Text("Back").foregroundStyle(.black)
            }
        }
        .foregroundStyle(.blue)
    }
}

#Preview {
    HStack {
        ForEach(0..<2) { index in
            FlashcardView(isFaceUp: index > 0)
        }
    }
    .padding()
}
