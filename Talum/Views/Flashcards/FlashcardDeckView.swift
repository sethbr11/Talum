//
//  FlashcardDeckView.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Holds the main flashcard UI, next/prev buttons
//

import SwiftUI

struct FlashcardDeckView: View {
    // - MARK: ViewModel
    @StateObject var viewModel: FlashcardDeckViewModel
    
    // - MARK: Explicit Initializer
    init(practiceOn: [VocabularyItem]) {
        _viewModel = StateObject(wrappedValue: FlashcardDeckViewModel(vocabulary: practiceOn))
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
        }
        .padding([.leading, .trailing, .bottom])
    }
}

#Preview {
    FlashcardDeckView(practiceOn: LanguageDataService.instance.topics[0].vocabulary)
}
