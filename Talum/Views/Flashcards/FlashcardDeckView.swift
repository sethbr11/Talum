//
//  FlashcardDeckView.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Holds the main flashcard UI, next/prev buttons
//

/// AI USAGE: Initial help with @StateObject, everything to do with persistence (topic id), and NavigationButton directions. All other code was only assisted by inspiration

import SwiftUI

struct FlashcardDeckView: View {
    // - MARK: ViewModel
    @StateObject var viewModel: FlashcardDeckViewModel
    
    // - MARK: Explicit Initializer
    init(topic: Topic) {
        _viewModel = StateObject(wrappedValue: FlashcardDeckViewModel(
            vocabulary: topic.vocabulary,
            topicID: topic.id.uuidString
        ))
    }

    // - MARK: View
    var body: some View {
        VStack {
            ProgressBar(
                text: "\(viewModel.cardNumber) of \(viewModel.totalCards)",
                progress: viewModel.cardNumber,
                total: viewModel.totalCards,
                onTop: true
            )
            .padding(.bottom)
            FlashcardView(flashcard: viewModel.currentCard)
            HStack {
                Spacer()
                NavigationButton(
                    direction: .previous,
                    isDisabled: viewModel.isFirstCard
                ) {
                    viewModel.prevCard()
                }
                Spacer()
                NavigationButton(
                    direction: .next,
                    isDisabled: viewModel.isLastCard
                ) {
                    viewModel.nextCard()
                }
                Spacer()
            }
            .padding(.top)
            
            Button(action: {
                viewModel.toggleCompletion()
            }) {
                Text(viewModel.completionButtonText)
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(viewModel.isCompleted ? Color.red : Color.green)
                    .foregroundStyle(.white)
                    .cornerRadius(10)
            }
            .padding(.top)
        }
        .padding([.leading, .trailing, .bottom])
        .navigationTitle("Flashcards")
    }
}

#Preview {
    FlashcardDeckView(topic: LanguageDataService.instance.topics[0])
}
