//
//  LanguageDataService.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Loads hard-coded Icelandic data
//

import Foundation

class LanguageDataService {
    static let instance = LanguageDataService()
    
    // Main array that holds all the app's content
    let topics: [Topic]

    private init() {
        self.topics = [
            // =========== TOPIC 1: GREETINGS ===========
            Topic(
                name: "Að Kynna Sig, Hluti Eitt",
                englishName: "Introducing Yourself, Part One",
                lessonDescription: "Introductory Icelandic greetings for basic conversation and interactions.",
                lessonPages: [
                    LessonPage(
                        title: "Hello and Goodbye",
                        content: "The most common and informal way to say 'Hello' in Icelandic is 'Halló'. This works in almost any situation.\n\nTo say 'Goodbye', you can simply say 'Bless'. You will often hear it said twice: 'Bless bless!'"
                    ),
                    LessonPage(
                        title: "Formal Greetings",
                        content: "If you want to be more formal, you can greet people based on the time of day.\n\n'Góðan daginn' (Good day) is the most common formal greeting.\n\nOthers include:\n- 'Góðan morgun' (Good morning)\n- 'Gott kvöld' (Good evening)\n- 'Góða nótt' (Good night)"
                    ),
                    LessonPage(
                        title: "Common Courtesies",
                        content: "A few other essential words:\n\n'Takk' (Thanks) is used all the time. You can also say 'Takk fyrir' (Thanks for...).\n\n'Já' means 'Yes', and 'Nei' means 'No'."
                    )
                ],
                vocabulary: [
                    VocabularyItem(icelandic: "Halló", english: "Hello"),
                    VocabularyItem(icelandic: "Góðan daginn", english: "Good day"),
                    VocabularyItem(icelandic: "Gaman að hitta þig", english: "Nice to meet you"),
                    VocabularyItem(icelandic: "(Við) Sjáumst", english: "See you later"),
                    VocabularyItem(icelandic: "Takk fyrir", english: "Thanks"),
                    VocabularyItem(icelandic: "Já", english: "Yes"),
                    VocabularyItem(icelandic: "Nei", english: "No"),
                    VocabularyItem(icelandic: "Ég er frá...", english: "I am from...")
                ],
                quiz: [
                    // Multiple Choice
                    QuizQuestion(
                        questionText: "How do you say 'Thanks' in Icelandic?",
                        options: ["Halló", "Takk", "Bless", "Nei"],
                        correctAnswer: "Takk"
                    ),
                    // Fill-in-the-Blank
                    QuizQuestion(
                        questionText: "What is the Icelandic word for 'Hello'?",
                        options: nil, // No options means fill-in-the-blank
                        correctAnswer: "Halló"
                    )
                ]
            ),
            
            // =========== TOPIC 2: COMMON PHRASES ===========
            Topic(
                name: "Að Kynna Sig, Hluti Tvö",
                englishName: "Introducing Yourself, Part Two",
                lessonDescription: "Build on part one by learning common conversational questions",
                lessonPages: [],
                vocabulary: [
                    VocabularyItem(icelandic: "Hvað heitir þú?", english: "What is your name?"),
                    VocabularyItem(icelandic: "Ég heiti...", english: "My name is..."),
                    VocabularyItem(icelandic: "Hvernig hefur þú það?", english: "How are you?"),
                    VocabularyItem(icelandic: "Ég segi gott/fínt", english: "I am good/fine"),
                    VocabularyItem(icelandic: "Hvaðan ert þú?", english: "Where are you from?"),
                    VocabularyItem(icelandic: "Hvað finnst þér gaman að gera?", english: "What do you like to do?")
                ],
                quiz: [
                    // Multiple Choice
                    QuizQuestion(
                        questionText: "What does 'Hvað heitir þú?' mean?",
                        options: ["How are you?", "What is your name?", "Where is the bathroom?", "My name is..."],
                        correctAnswer: "What is your name?"
                    ),
                    QuizQuestion(
                        questionText: "Ég heiti ___",
                        options: ["Gunnar", "halló", "Ameríku", "gott"],
                        correctAnswer: "Gunnar"
                    ),
                    // Fill-in-the-Blank
                ]
            ),
            
            // =========== TOPIC 3: ICELANDIC STRUCTURE ===========
            Topic(
                name: "Íslensk Málskipan",
                englishName: "Icelandic Language Structure",
                lessonDescription: "Learn basic structures of Icelandic words and phrases",
                lessonPages: [],
                vocabulary: [
                    VocabularyItem(icelandic: "Karlkyn (kk)", english: "Icelandic's Masculine Noun Designation"),
                    VocabularyItem(icelandic: "Kvenkyn (kvk)", english: "Icelandic's Feminine Noun Designation"),
                    VocabularyItem(icelandic: "Hvorugkyn (hvk)", english: "Icelandic's Neuter Noun Designation"),
                    VocabularyItem(icelandic: "Nefnifall", english: "Icelandic's nominative case"),
                    VocabularyItem(icelandic: "Polfall", english: "Icelandic's accusative case"),
                    VocabularyItem(icelandic: "Pagufall", english: "Icelandic's dative case"),
                    VocabularyItem(icelandic: "Eignarfall", english: "Icelandic's genetive case"),
                    VocabularyItem(icelandic: "-i, -ur, -ll, -nn, -ir", english: "Common Masculine (kk) Endings"),
                    VocabularyItem(icelandic: "-a, -un, -ing, anything else (40%)", english: "Common Feminine (kvk) Endings"),
                    VocabularyItem(icelandic: "anything else (60%)", english: "Common Neuter (hvk) Endings"),
                ],
                quiz: []
            ),
            
            // =========== TOPIC 4: NUMBERS ===========
            Topic(
                name: "Tölur",
                englishName: "Numbers",
                lessonDescription: "Learn numbers",
                lessonPages: [],
                vocabulary: [
                    VocabularyItem(icelandic: "núl", english: "zero (0)"),
                    VocabularyItem(icelandic: "einn/ein/eitt", english: "one (1)"),
                    VocabularyItem(icelandic: "tveir/tvær/tvö", english: "two (2)"),
                    VocabularyItem(icelandic: "Þrír/þrjár/þrjú", english: "three (3)"),
                    VocabularyItem(icelandic: "fjórir/fjórar/fjógur", english: "four (4)"),
                    VocabularyItem(icelandic: "fimm", english: "five (5)"),
                    VocabularyItem(icelandic: "sex", english: "six(6)"),
                    VocabularyItem(icelandic: "sjö", english: "seven (7)"),
                    VocabularyItem(icelandic: "átta", english: "eight (8)"),
                    VocabularyItem(icelandic: "níu", english: "nine (9)"),
                    VocabularyItem(icelandic: "tíu", english: "ten (10)"),
                    VocabularyItem(icelandic: "ellefu", english: "eleven (11)"),
                    VocabularyItem(icelandic: "tólf", english: "twelve (12)"),
                    VocabularyItem(icelandic: "þrettán", english: "thirteen (13)"),
                    VocabularyItem(icelandic: "fjórtán", english: "fourteen (14)"),
                    VocabularyItem(icelandic: "fimmtán", english: "fifteen (15)"),
                    VocabularyItem(icelandic: "sextán", english: "sixteen (16)"),
                    VocabularyItem(icelandic: "sautján", english: "seventeen (17)"),
                    VocabularyItem(icelandic: "átján", english: "eighteen (18)"),
                    VocabularyItem(icelandic: "nítján", english: "nineteen (19)"),
                    VocabularyItem(icelandic: "tuttugu", english: "twenty (20)"),
                    VocabularyItem(icelandic: "þrjátíu", english: "thirty (30)"),
                    VocabularyItem(icelandic: "fjörutíu", english: "forty (40)"),
                    VocabularyItem(icelandic: "fimmtíu", english: "fifty (50)"),
                    VocabularyItem(icelandic: "sextíu", english: "sixty (60)"),
                    VocabularyItem(icelandic: "sjötíu", english: "seventy (70)"),
                    VocabularyItem(icelandic: "áttatíu", english: "eighty (80)"),
                    VocabularyItem(icelandic: "níutíu", english: "ninety (90)"),
                    VocabularyItem(icelandic: "hundrað/einn hundrað", english: "one hundred (100)"),
                    VocabularyItem(icelandic: "tvö hundruð", english: "two hundred (200)"),
                    VocabularyItem(icelandic: "þúsund/eitt þúsund", english: "one thousand (1000)"),
                    VocabularyItem(icelandic: "tvö þúsund", english: "two thousand (2000)"),
                ],
                quiz: []
            ),
            
            // =========== TOPIC 5: TIME ===========
            Topic(
                name: "Að Segja Tímann",
                englishName: "Telling the Time",
                lessonDescription: "Learn words and phrases revolving around telling time.",
                lessonPages: [],
                vocabulary: [
                    VocabularyItem(icelandic: "Mánudaginn", english: "Monday"),
                    VocabularyItem(icelandic: "Þriðudaginn", english: "Tuesday"),
                    VocabularyItem(icelandic: "Miðvikudaginn", english: "Wednesday"),
                    VocabularyItem(icelandic: "Fimmtudaginn", english: "Thursday"),
                    VocabularyItem(icelandic: "Föstudaginn", english: "Friday"),
                    VocabularyItem(icelandic: "Laugardaginn", english: "Saturday"),
                    VocabularyItem(icelandic: "Sunnudaginn", english: "Sunday"),
                    VocabularyItem(icelandic: "yfir", english: "after/after the hour until the half hour"),
                    VocabularyItem(icelandic: "hálf", english: "on the half hour"),
                    VocabularyItem(icelandic: "í", english: "before the hour and after the half hour"),
                    VocabularyItem(icelandic: "klukkan hvað...", english: "what time...")
                ],
                quiz:[
                    QuizQuestion(
                        questionText: "Which one means 6:41?",
                        options: ["", "", "", "nítján í sjö"],
                        correctAnswer: "nítján í sjö"
                    ),
                    QuizQuestion(
                        questionText: "",
                        options: ["","","",""],
                        correctAnswer: ""
                    ),
                ]
            )
        ]
    }
}
