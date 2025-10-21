# Project 1: Language Learnign App, Talum

**Student Name:** Seth Brock
**Date:** Oct 22, 2025
**Proposed Grade:** A-

## Project Outline/Checklist (from Google Gemini)

**Strategy:**

1.  **Secure the "B" Grade:** Focus 100% on completing all "Required Tasks" from the PDF.
2.  **Attempt the "A" Grade:** If you complete the "B" tasks with time to spare, implement the "A" feature. The PDF strongly suggests a quiz feature.
3.  **Nail the Submission:** The submission instructions are very specific and have point deductions. Leave at least 1-2 hours at the end _just_ for packaging and uploading.

### Phase 1: Project Setup & Asset Generation (Est. 1-2 Hours)

- **1. Project Foundation:**
  - [x] Create a brand new Xcode project.
  - [x] Name it something logical for now (you'll rename the folder at the end).
- **2. Data Model Design:**
  - [ ] Plan your data structures. You'll likely need `structs` for `Topic`, `Lesson`, and `Flashcard`.
  - [ ] Plan your persistence strategy. For speed, `@AppStorage` or `UserDefaults` is likely fastest for tracking completion status.
- **3. Asset Generation (Icelandic):**
  - [ ] Use a tool like ChatGPT to generate your language assets for Icelandic, as suggested in the PDF
  - [ ] **Topics:** Define 5-10 topics (e.g., "Basic Greetings," "Numbers," "Food," "Weather," "Family").
  - [ ] **Lessons:** For each topic, get a short lesson.
  - [ ] **Vocabulary:** For each topic, get a vocabulary list (e.g., 10-15 Icelandic-English pairs).
  - [ ] **(Optional - for "A" Grade):** While you're at it, generate a 5-10 question quiz for each topic (multiple choice or fill-in-the-blank).

### Phase 2: Core App Features ("B" Grade) (Est. 20-24 Hours)

- **4. Main Navigation & Lesson View:**
  - [ ] Create the main view: A `List` or `NavigationSplitView` showing all your Icelandic topics.
  - [ ] Make each topic navigable to a detail view.
  - [ ] Create the `LessonView`:
    - [ ] Display the lesson text you generated.
    - [ ] Add a "Mark as Read" button.
- **5. Flashcard Activity View:**
  - [ ] Create the `FlashcardView`.
  - [ ] **Card Data:** Load the vocabulary for the selected topic.
  - [ ] **Shuffling:** Randomly shuffle the vocabulary terms _each time_ the user opens this activity. (e.g., `topic.vocabulary.shuffled()`).
  - [ ] **Card Flip:**
    - [ ] Implement the flashcard flip (showing Icelandic on one side, English on the other).
    - [ ] Ensure the flip is _visually animated_. (Hint: Use `rotation3DEffect`).
  - [ ] **Navigation:** Add "Next" and "Previous" buttons to go through the shuffled deck.
  - [ ] **Completion:** Add a "Mark as Completed" button for the flashcard activity.
- **6. Progress Tracking & Persistence:**
  - [ ] **Data Storage:** Use your chosen persistence method (like `@AppStorage`) to save the "isRead" and "isCompleted" status for each topic.
  - [ ] **Display Progress:** On your main topic list, visually show the user's progress (e.g., checkmarks next to completed lessons/flashcards).
  - [ ] **Toggle Completion:** Ensure the "Mark as Read" / "Mark as Completed" buttons are toggles. The user must be able to mark them as _not completed_ again.
- **7. UI & App Polish:**
  - [ ] **Layout:** Test your app in both portrait and landscape. Adjust views as needed so they are usable in both orientations.
  - [ ] **App Icon:** Add a "nice app icon" to your project's Asset Catalog. (e.g., a simple icon representing Iceland or language).
  - [ ] **Code Quality:**
    - [ ] Follow Swift/SwiftUI best practices.
    - [ ] Fix all compiler errors and warnings.
    - [ ] Ensure code is clean and readable.
  - [ ] **Target OS:** Ensure your project targets the latest iOS, version 26.

### Phase 3: "A" Grade Feature (Est. 4-5 Hours, if time permits)

- **8. Quiz Feature:**
  - [ ] Create a `QuizView`.
  - [ ] Load the quiz questions you generated in Phase 1.
  - [ ] Implement the quiz logic (e.g., multiple choice, fill-in-the-blank).
  - [ ] Score the quiz and show the user their results.
  - [ ] **High Scores:** Keep track of high scores for each quiz. (This will also need to be persistent).
  - [ ] **Impressive Extra:** If you _still_ have time, add the time bonus feature mentioned in the PDF.

### Phase 4: Final Packaging & Submission (Est. 1-2 Hours)

**STOP CODING.** This phase is just for packaging. Do not skip any steps.

- **9. Fill out Rubric:**
  - [ ] Open the `Project 1 Rubric Language Learning App.xlsx` file.
  - [ ] Fill in your self-assessed score for each item.
  - [ ] **Crucially:** Write the explanation for your "A" feature, if you did one.
  - [ ] **Crucially:** Write your "Project 1 learning experience" paragraph at the bottom of the rubric.
  - [ ] Save the _completed_ rubric file.
- **10. Create README:**
  - [ ] In the root folder of your project (where the `.xcodeproj` file is), create a new file named `README` (e.g., `README.md` or `README.txt`).
  - [ ] In this file, write your explanation of what you did well and not so well, "selling" your grade.
- **11. Prepare Project Folder:**
  - [ ] Place the completed rubric file (`Project 1 Rubric Language Learning App.xlsx`) into the root project folder (alongside the `README` and `.xcodeproj` file).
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
 |   ┣ 📜 LanguageLearningApp.swift  (Your main @main App struct)
 |   ┗ 📦 Assets.xcassets            (Contains your app icon)
 |
 ┣ 📁 Models/
 |   ┣ 📜 Topic.swift                (Struct: holds topic name, lesson content, vocab list)
 |   ┣ 📜 VocabularyItem.swift       (Struct: holds Icelandic word, English translation)
 |   ┣ 📜 QuizQuestion.swift         (Struct: holds quiz question, options, correct answer)
 |   ┗ 📜 Progress.swift             (Struct/Class: to model the user's progress data)
 |
 ┣ 📁 ViewModels/
 |   ┣ 📜 TopicListViewModel.swift   (Class: Loads all topics, manages overall progress)
 |   ┣ 📜 FlashcardViewModel.swift   (Class: Manages the flashcard deck for a topic, handles shufflin,
 |   |                                card flipping logic, and completion status)
 |   ┣ 📜 LessonViewModel.swift      (Class: Manages the "read" status for a lesson)
 |   ┗ 📜 QuizViewModel.swift        (Class: Manages quiz logic, scoring, and high scores)
 |
 ┣ 📁 Views/
 |   ┣ 📁 TopicList/
 |   |   ┗ 📜 TopicListView.swift      (View: The main screen showing all topics)
 |   |
 |   ┣ 📁 Lesson/
 |   |   ┗ 📜 LessonView.swift         (View: Displays the lesson text)
 |   |
 |   ┣ 📁 Flashcards/
 |   |   ┣ 📜 FlashcardDeckView.swift  (View: Holds the main flashcard UI, next/prev buttons)
 |   |   ┗ 📜 FlashcardView.swift      (View: Represents a single flipping card, handles animation)
 |   |
 |   ┣ 📁 Quiz/
 |   |   ┗ 📜 QuizView.swift           (View: Displays quiz questions and options)
 |   |
 |   ┗ 📁 Components/
 |       ┗ 📜 ProgressIconView.swift (View: A reusable checkmark or circle to show progress)
 |
 ┣ 📁 Services/
 |   ┣ 📜 LanguageDataService.swift  (Loads your hard-coded Icelandic data)
 |   ┣ 📜 PersistenceService.swift   (Handles saving/loading progress to/from UserDefaults)
 |
 ┣ 📜 README.md                      (Your write-up for the submission)
 ┗ 📜 Project 1 Rubric...xlsx        (The rubric you fill out)
```

### How This Works:

- **Models:** These are just data structures. They hold your content (e.g., `Topic`, `VocabularyItem`).
- **Views:** These are your SwiftUI files. They are "dumb" and only responsible for displaying data and sending user actions (like a button tap) to the ViewModel.
- **ViewModels:** These are the "brains." A `FlashcardViewModel` will load the vocabulary for a topic, shuffle the cards, keep track of which card is current, and save the "completed" status (likely by talking to the `PersistenceService`).
- **Services:** These are helper objects. The `PersistenceService` is a great example, as it centralizes the logic for saving and loading progress, so your ViewModels don't all have to know _how_ to do it.
