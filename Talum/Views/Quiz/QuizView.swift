//
//  QuizView.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Displays quiz questions and options
//

import SwiftUI

struct QuizView: View {
    let quizOn: [QuizQuestion]
    var body: some View {
        Text("Quiz View (To be built)")
            .navigationTitle("Quiz")
    }
}

#Preview {
    QuizView(quizOn: LanguageDataService.instance.topics[0].quiz)
}
