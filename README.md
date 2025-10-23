# Project 1: Language Learnign App, Talum

**Student Name:** Seth Brock<br>
**Date:** Oct 22, 2025<br>
**Time Spent:** Approx. 15hrs 30min<br>
**Proposed Grade:** A

Talum is in reference to the Icelandic word "tölum" and roughly denotes the sentiment of "let's speak" (see the Icelandic Dictionary for [tal](https://bin.arnastofnun.is/leit/tal)). The app is designed to help people learn Icelandic since it is not covered well in most langauge learning apps already.

I am not sure what the anticipated number of hours is, but if mine looks low, it's only because I have so much going on that I have to spend time on elsewhere. Proportionate to the amount of time I am able to give other projects and assignments, this is actually quite a lot. In addition, while [AI](https://gemini.google.com/share/bda37028e323) was used extensively on this project, it was used appropriately and responsibly (except for with persistence—that could have been done more responsibly) with the intent to help me learn while delivering good quality. For all these reasons and for the filled out rubric, only missing points on persistence and landscape orientation and making up for missed points with extra features, I propose an "A" grade.

## Project Outline/Checklist (from Google Gemini)

### Phase 1: Project Setup & Asset Generation (Est. 1-2 Hours)

- **1. Project Foundation:**
  - [x] Create a brand new Xcode project.
  - [x] Name it something logical for now (you'll rename the folder at the end).
- **2. Data Model Design:**
  - [x] Plan your data structures. You'll likely need `structs` for `Topic`, `Lesson`, and `Flashcard`.
  - [ ] Plan your persistence strategy. For speed, `@AppStorage` or `UserDefaults` is likely fastest for tracking completion status.
- **3. Asset Generation (Icelandic):**
  - [x] Use a tool like ChatGPT to generate your language assets for Icelandic, as suggested in the PDF
  - [x] **Topics:** Define 5-10 topics (e.g., "Basic Greetings," "Numbers," "Food," "Weather," "Family").
  - [x] **Lessons:** For each topic, get a short lesson.
  - [x] **Vocabulary:** For each topic, get a vocabulary list (e.g., 10-15 Icelandic-English pairs).
  - [x] **(Optional - for "A" Grade):** While you're at it, generate a 5-10 question quiz for each topic (multiple choice or fill-in-the-blank).

### Phase 2: Core App Features ("B" Grade) (Est. 20-24 Hours)

- **4. Main Navigation & Lesson View:**
  - [x] Create the main view: A `List` or `NavigationSplitView` showing all your Icelandic topics.
  - [x] Make each topic navigable to a detail view.
  - [x] Create the `LessonView`:
    - [x] Display the lesson text you generated.
    - [x] Add a "Mark as Read" button.
- **5. Flashcard Activity View:**
  - [x] Create the `FlashcardView`.
  - [x] **Card Data:** Load the vocabulary for the selected topic.
  - [x] **Shuffling:** Randomly shuffle the vocabulary terms _each time_ the user opens this activity. (e.g., `topic.vocabulary.shuffled()`).
  - [x] **Card Flip:**
    - [x] Implement the flashcard flip (showing Icelandic on one side, English on the other).
    - [ ] Ensure the flip is _visually animated_. (Hint: Use `rotation3DEffect`).
  - [x] **Navigation:** Add "Next" and "Previous" buttons to go through the shuffled deck.
  - [x] **Completion:** Add a "Mark as Completed" button for the flashcard activity.
- **6. Progress Tracking & Persistence:**
  - [ ] **Data Storage:** Use your chosen persistence method (like `@AppStorage`) to save the "isRead" and "isCompleted" status for each topic. **IMPLEMENTED, BUT NOT PERSISTING THROUGH SESSIONS**
  - [x] **Display Progress:** On your main topic list, visually show the user's progress (e.g., checkmarks next to completed lessons/flashcards). **INSTEAD OF ON EACH TOPIC, DID IT FOR EACH PART OF THE TOPIC.**
  - [x] **Toggle Completion:** Ensure the "Mark as Read" / "Mark as Completed" buttons are toggles. The user must be able to mark them as _not completed_ again.
- **7. UI & App Polish:**
  - [ ] **Layout:** Test your app in both portrait and landscape. Adjust views as needed so they are usable in both orientations. **MOSTLY WORKS, BUT WAS NOT OPTIMIZED—DIDN'T GET TO IT.**
  - [x] **App Icon:** Add a "nice app icon" to your project's Asset Catalog. (e.g., a simple icon representing Iceland or language).
  - [x] **Code Quality:**
    - [x] Follow Swift/SwiftUI best practices.
    - [x] Fix all compiler errors and warnings.
    - [x] Ensure code is clean and readable.
  - [x] **Target OS:** Ensure your project targets the latest iOS, version 26.

### Phase 3: "A" Grade Feature (Est. 4-5 Hours, if time permits)

- **8. Quiz Feature:**
  - [x] Create a `QuizView`.
  - [x] Load the quiz questions you generated in Phase 1.
  - [x] Implement the quiz logic (e.g., multiple choice, fill-in-the-blank).
  - [x] Score the quiz and show the user their results.
  - [x] **Latest Scores:** Keep track of latest scores for each quiz. Was originally high score, but changed to just be the score of the last attempt.

### Phase 4: Final Packaging & Submission (Est. 1-2 Hours)

**STOP CODING.** This phase is just for packaging. Do not skip any steps.

- **9. Fill out Rubric:**
  - [x] Open the rubric file.
  - [x] Fill in your self-assessed score for each item.
  - [x] Write the explanation for your "A" feature, if you did one.
  - [ ] Write your "Project 1 learning experience" paragraph at the bottom of the rubric.
- **10. Create README:**
  - [x] In the root folder of your project (where the `.xcodeproj` file is), create a new file named `README` (e.g., `README.md` or `README.txt`).
  - [ ] In this file, write your explanation of what you did well and not so well, "selling" your grade.
- **11. Prepare Project Folder:**
  - [ ] Place the completed rubric file into the root project folder (alongside the `README` and `.xcodeproj` file).
  - [ ] **Close Xcode.**
  - [ ] Find the root folder of your project.
  - [ ] **Rename the folder** to the exact format: `Lastname Firstname Project 1` (e.g., `Doe John Project 1`).
- **12. Zip & Verify:**
  - [ ] **Zip** the _renamed_ folder (e.g., right-click > Compress "Lastname Firstname Project 1").
  - [ ] **Self-Check (Critical):**
    - [ ] Copy the new `.zip` file to a completely different, empty directory.
    - [ ] Unzip it.
    - [ ] Verify the unzipped folder is named _exactly_ `Lastname Firstname Project 1`.
    - [ ] Open the project from this new folder and confirm it still builds and runs.
- **13. Submit:**
  - [ ] Upload the _verified_ `.zip` file to Learning Suite.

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

### How This Works:

- **Models:** These are just data structures. They hold your content (e.g., `Topic`, `VocabularyItem`).
- **Views:** These are your SwiftUI files. They are "dumb" and only responsible for displaying data and sending user actions (like a button tap) to the ViewModel.
- **ViewModels:** These are the "brains." A `FlashcardViewModel` will load the vocabulary for a topic, shuffle the cards, keep track of which card is current, and save the "completed" status (likely by talking to the `PersistenceService`).
- **Services:** These are helper objects. The `PersistenceService` is a great example, as it centralizes the logic for saving and loading progress, so your ViewModels don't all have to know _how_ to do it.
