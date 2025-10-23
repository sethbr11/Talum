# Project 1: Language Learnign App, Talum

Talum is in reference to the Icelandic word "tölum" and roughly denotes the sentiment of "let's speak" (see the Icelandic Dictionary for [tal](https://bin.arnastofnun.is/leit/tal)). The app is designed to help people learn Icelandic since it is not covered well in most langauge learning apps already.

## Folder Structure

```
📁 Lastname Firstname Project 1/
 |
 ┣ 📁 Application/
 |   ┣ 📜 TalumApp.swift
 |   ┣ 📜 LaunchScreen.storyboard
 |   ┗ 📦 Assets.xcassets
 |       ┣ 📜 AppIcon.png
 |       ┗ 📜 LaunchScreenLogo.png
 |
 ┣ 📁 Models/
 |   ┣ 📜 Topic.swift
 |   ┣ 📜 VocabularyItem.swift
 |   ┣ 📜 QuizQuestion.swift
 |   ┣ 📜 TopicProgress.swift
 |   ┗ 📜 LessonPage.swift
 |
 ┣ 📁 ViewModels/
 |   ┣ 📜 TopicListViewModel.swift
 |   ┣ 📜 FlashcardDeckViewModel.swift
 |   ┣ 📜 LessonViewModel.swift
 |   ┣ 📜 QuizDoneViewModel.swift
 |   ┗ 📜 QuizViewModel.swift
 |
 ┣ 📁 Views/
 |   ┣ 📁 TopicList/
 |   |   ┣ 📜 TopicDetailView.swift
 |   |   ┣ 📜 TopicListView.swift
 |   |   ┗ 📜 TopicView.swift
 |   |
 |   ┣ 📁 Lesson/
 |   |   ┗ 📜 LessonView.swift
 |   |
 |   ┣ 📁 Flashcards/
 |   |   ┣ 📜 FlashcardDeckView.swift
 |   |   ┗ 📜 FlashcardView.swift
 |   |
 |   ┣ 📁 Quiz/
 |   |   ┣ 📜 QuizDoneView.swift
 |   |   ┗ 📜 QuizView.swift
 |   |
 |   ┗ 📁 Components/
 |       ┣ 📜 NavigationButton.swift
 |       ┗ 📜 ProgressBar.swift
 |
 ┣ 📁 Services/
 |   ┣ 📜 LanguageDataService.swift
 |   ┗ 📜 PersistenceService.swift
 |
 ┣ 📜 README.md
 ┗ 📜 Project 1 Rubric...xlsx
```
