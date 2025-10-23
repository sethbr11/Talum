//
//  LessonView.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Displays the lesson text
//

/// AI USAGE: Long press to translate, swipe to go to next lesson page (TabView). Most everything else was done just with AI inspiration.

import SwiftUI

struct LessonView: View {
    // - MARK: ViewModel
    @StateObject var viewModel: LessonViewModel

    // - MARK: Explicit Initializer
    init(topic: Topic) {
        _viewModel = StateObject(wrappedValue: LessonViewModel(
            lessonName: topic.name,
            engLessonName: topic.englishName,
            pages: topic.lessonPages,
            topicID: topic.id.uuidString
        ))
    }

    // - MARK: View
    var body: some View {
        VStack {
            ProgressBar(
                text: viewModel.progressText,
                progress: viewModel.progress,
                total: viewModel.total
            )

            TabView(selection: $viewModel.currentPage) {
                ForEach(viewModel.pages.indices, id: \.self) { index in
                    let page = viewModel.pages[index]
                    ZStack {
                        VStack(alignment: .leading, spacing: 20) {
                            Text(viewModel.isTranslating ? page.englishTitle : page.title)
                                .font(.largeTitle)
                                .fontWeight(.bold)
                            ScrollView {
                                Text(viewModel.isTranslating ?
                                     page.englishContent :
                                     page.content
                                )
                                .font(.body)
                                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
                            }
                            Spacer()
                            if index == viewModel.pages.count - 1 {
                                Button(action: viewModel.markAsCompleted) {
                                    Text(viewModel.completeButtonText)
                                        .font(.headline)
                                        .frame(maxWidth: .infinity)
                                        .padding()
                                        .background(viewModel.isCompleted ? Color.red : Color.green)
                                        .foregroundStyle(.white)
                                        .cornerRadius(10)
                                }
                                .padding()
                            } else {
                                HStack {
                                    Spacer()
                                    Text(viewModel.swipingText)
                                        .foregroundStyle(.gray)
                                    Image(systemName: "arrow.right")
                                        .font(.title)
                                        .foregroundStyle(.gray)
                                    Spacer()
                                }
                                .padding()
                            }
                        }
                        .padding()
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .contentShape(Rectangle())
                    .onLongPressGesture(pressing: { isPressing in
                        viewModel.isTranslating = isPressing
                    }, perform: {})
                    .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .automatic))
        }
        .background(viewModel.isTranslating ?
             Color(red: 255/255, green: 255/255, blue: 197/255) :
             Color.clear
        )
        .navigationTitle(viewModel.isTranslating ?
             viewModel.engLessonName :
             viewModel.lessonName
        )
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    return NavigationStack {
        LessonView(
            topic: LanguageDataService.instance.topics[0]
        )
    }
}
