//
//  LessonView.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Displays the lesson text
//

import SwiftUI

struct LessonView: View {
    let lessonName: String
    let engLessonName: String
    let pages: [LessonPage]

    @State private var currentPage = 0
    @State private var isTranslating = false

    var body: some View {
        VStack {
            let progress = Double(currentPage + 1)
            let total = Double(pages.count)

            // Progress bar and page indicator
            VStack {
                ProgressView(value: progress, total: total)
                    .animation(.easeInOut, value: progress)
                Text(isTranslating ?
                     "Page \(currentPage + 1) of \(pages.count)" :
                     "Síða \(currentPage + 1) af \(pages.count)"
                )
                .font(.caption)
                .foregroundStyle(.secondary)
            }
            .padding(.horizontal)

            // Pages
            TabView(selection: $currentPage) {
                ForEach(pages.indices, id: \.self) { index in
                    let page = pages[index]

                    ZStack {
                        VStack(alignment: .leading, spacing: 20) {
                            Text(isTranslating ? page.englishTitle : page.title)
                                .font(.largeTitle)
                                .fontWeight(.bold)

                            ScrollView {
                                Text(isTranslating ? page.englishContent : page.content)
                                    .font(.body)
                            }
                            Spacer()

                            if index == pages.count - 1 {
                                Button(action: {
                                    print("Lesson marked as read!")
                                }) {
                                    Text(isTranslating ? "Mark Lesson as Completed" : "Merkja kennslustund sem lokið")
                                        .font(.headline)
                                        .frame(maxWidth: .infinity)
                                        .padding()
                                        .background(Color.blue)
                                        .foregroundColor(.white)
                                        .cornerRadius(10)
                                }
                                .padding()
                            } else {
                                HStack {
                                    Spacer()
                                    Text(isTranslating ? "Swipe to go to the next page" : "Strjúktu til að fara á næstu síðu")
                                        .foregroundColor(.gray)
                                    Image(systemName: "arrow.right")
                                        .font(.title)
                                        .foregroundColor(.gray)
                                    Spacer()
                                }
                                .padding()
                            }
                        }
                        .padding()
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .contentShape(Rectangle()) // make the entire page tappable
                    .animation(.easeInOut(duration: 0.2), value: isTranslating)
                    .onLongPressGesture(pressing: { pressing in
                        isTranslating = pressing
                    }, perform: {})
                    .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .automatic))
        }
        .background(isTranslating ? Color(red: 1.0, green: 255/255, blue: 197/255) : Color.clear)
        .navigationTitle(isTranslating ? engLessonName : lessonName)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    return NavigationStack {
        LessonView(
            lessonName: LanguageDataService.instance.topics[0].name,
            engLessonName: LanguageDataService.instance.topics[0].englishName,
            pages: LanguageDataService.instance.topics[0].lessonPages
        )
    }
}

