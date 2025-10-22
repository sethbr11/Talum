//
//  LanguageDataService.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//  Loads hard-coded Icelandic data
//  General outlines were created by the author, but ChatGPT was very helpful in filling content out:
//      https://chatgpt.com/share/68f88d44-77e4-8008-b85d-c09c5566ad53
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
                        title: "Kveðjur og Kynning",
                        englishTitle: "Greetings and Introduction",
                        content: """
                        Í þessum hluta lærir þú að heilsa, kynna þig, og nota einföld orðasambönd til að hefja samtal.
                        
                        🇮🇸 Halló! – Hello!
                        🇮🇸 Góðan daginn – Good day!
                        🇮🇸 Gaman að hitta þig – Nice to meet you.
                        
                        👉 Notaðu 'Ég heiti...' þegar þú segir nafnið þitt:
                        Ég heiti Joe. – My name is Joe.
                        
                        Æfing: Segðu nafnið þitt:
                        Ég heiti ___.
                        """,
                        englishContent: """
                        In this section you will learn how to greet, introduce yourself, and use simple phrases to start a conversation.

                        🇮🇸 Halló! – Hello!
                        🇮🇸 Góðan daginn – Good day!
                        🇮🇸 Gaman að hitta þig – Nice to meet you.

                        👉 Use 'Ég heiti...' when saying your name:
                        Ég heiti Joe. – My name is Joe.

                        Exercise: Say your name:
                        Ég heiti ___.
                        """,
                    ),
                    LessonPage(
                        title: "Að Spyrja og Svara Einföldum Spurningum",
                        englishTitle: "Asking and Answering Simple Questions",
                        content: """
                        Spurningar:
                        - Hvað heitir þú? – What is your name?
                        - Hvaðan ert þú? – Where are you from?
                        - Hvernig hefur þú það? – How are you?

                        Svör:
                        - Ég heiti ... – My name is ...
                        - Ég er frá ... – I am from ...
                        - Ég hef það gott/fínt – I’m doing well/fine.

                        Lærðu einnig kurteisisorð:
                        - Takk fyrir – Thank you
                        - Já / Nei – Yes / No
                        - Sjáumst! – See you!
                        
                        Við munum fara meira yfir spurningarnar í næsta kennslustund.
                        """,
                        englishContent: """
                        Questions:
                        - Hvað heitir þú? – What is your name?
                        - Hvaðan ert þú? – Where are you from?
                        - Hvernig hefur þú það? – How are you?

                        Answers:
                        - Ég heiti ... – My name is ...
                        - Ég er frá ... – I am from ...
                        - Ég hef það gott/fínt – I’m doing well/fine.

                        Also learn polite words:
                        - Takk fyrir – Thank you
                        - Já / Nei – Yes / No
                        - Sjáumst! – See you!
                        
                        We will go over questions more in the next lesson.
                        """,
                    ),
                    LessonPage(
                        title: "Framburður og Áhersla",
                        englishTitle: "Pronunciation and Emphasis",
                        content: """
                        Íslenskur framburður leggur áherslu á fyrsta atkvæði í hverju orði.
                        
                        • ð er eins og 'th' í 'this'
                        • þ er eins og 'th' í 'thing'
                        • Hv er eins og 'kv'
                        • Ei er eins og 'ay'
                        • Æ er eins og 'eye'
                        • Au er eins og 'oi'
                        
                        Dæmi: 
                        - Þakka þér fyrir (Thank you)
                        - Hvað segir þú gott? (How are you?)
                        """,
                        englishContent: """
                        Icelandic pronunciation emphasizes the first syllable of each word.
                        
                        • ð is like 'th' in 'this'
                        • þ is like 'th' in 'thing'
                        • Hv is like 'kv'
                        • Ei is like 'ay'
                        • Æ is like 'eye'
                        • Au is like 'oi'
                        
                        Examples:
                        - Þakka þér fyrir (Thank you)
                        - Hvað segir þú gott? (How are you?)
                        """,
                    ),
                ],
                vocabulary: [
                    VocabularyItem(icelandic: "Halló", english: "Hello"),
                    VocabularyItem(icelandic: "Góðan daginn", english: "Good day"),
                    VocabularyItem(icelandic: "Gaman að hitta þig", english: "Nice to meet you"),
                    VocabularyItem(icelandic: "Sjáumst", english: "See you later"),
                    VocabularyItem(icelandic: "Takk fyrir", english: "Thanks"),
                    VocabularyItem(icelandic: "Já", english: "Yes"),
                    VocabularyItem(icelandic: "Nei", english: "No"),
                    VocabularyItem(icelandic: "Ég er frá...", english: "I am from..."),
                    VocabularyItem(icelandic: "Ég heiti...", english: "My name is..."),
                    VocabularyItem(icelandic: "Bless", english: "Goodbye"),
                    VocabularyItem(icelandic: "Kærar þakkir", english: "Many thanks"),
                    VocabularyItem(icelandic: "Velkomin(n)", english: "Welcome"),
                    VocabularyItem(icelandic: "Gott kvöld", english: "Good evening")
                ],
                quiz: [
                    QuizQuestion(
                        questionText: "How do you say 'Thanks' in Icelandic?",
                        options: ["Halló", "Takk", "Bless", "Nei"],
                        correctAnswer: "Takk"
                    ),
                    QuizQuestion(
                        questionText: "What is the Icelandic for 'Hello'?",
                        options: nil,
                        correctAnswer: "Halló"
                    ),
                    QuizQuestion(
                        questionText: "Translate: 'Nice to meet you'.",
                        options: ["Góðan daginn", "Gaman að hitta þig", "Bless", "Takk fyrir"],
                        correctAnswer: "Gaman að hitta þig"
                    ),
                    QuizQuestion(
                        questionText: "What is the Icelandic for 'Yes'?",
                        options: ["Já", "Nei", "Kannski", "Bless"],
                        correctAnswer: "Já"
                    ),
                    QuizQuestion(
                        questionText: "How do you say 'Good day'?",
                        options: ["Góðan daginn", "Gott kvöld", "Sjáumst", "Góðan morgun"],
                        correctAnswer: "Góðan daginn"
                    ),
                    QuizQuestion(
                        questionText: "What does 'Sjáumst' mean?",
                        options: ["See you later", "Thank you", "Nice to meet you", "Goodbye"],
                        correctAnswer: "See you later"
                    ),
                    QuizQuestion(
                        questionText: "What does 'Nei' mean?",
                        options: ["Yes", "No", "Maybe", "Later"],
                        correctAnswer: "No"
                    ),
                    QuizQuestion(
                        questionText: "Which letter or letter combination sounds like 'th' in 'this'?",
                        options: ["ð", "þ", "hv", "æ"],
                        correctAnswer: "ð"
                    ),
                    QuizQuestion(
                        questionText: "Which word means 'Goodbye'?",
                        options: ["Bless", "Takk", "Halló", "Já"],
                        correctAnswer: "Bless"
                    ),
                    QuizQuestion(
                        questionText: "Translate 'Ég er frá Ameríku'.",
                        options: ["I am American", "I am from America", "I am not American", "I am not from America"],
                        correctAnswer: "I am from America"
                    ),
                    QuizQuestion(
                        questionText: "What does 'Velkomin' mean?",
                        options: ["Welcome", "Goodbye", "Please", "Sorry"],
                        correctAnswer: "Welcome"
                    ),
                    QuizQuestion(
                        questionText: "Fill in the blank: ____ að hitta þig.",
                        options: nil,
                        correctAnswer: "Gaman"
                    ),
                    QuizQuestion(
                        questionText: "Which of these is a polite way to say 'thank you very much'?",
                        options: ["Kærar þakkir", "Bless", "Nei takk", "Halló"],
                        correctAnswer: "Kærar þakkir"
                    ),
                    QuizQuestion(
                        questionText: "What is emphasized in Icelandic pronunciation?",
                        options: ["The first syllable", "The last syllable", "Vowels only", "Middle syllable"],
                        correctAnswer: "The first syllable"
                    ),
                    QuizQuestion(
                        questionText: "Which word uses the 'þ' sound?",
                        options: ["Þakka þér", "Halló", "Já", "Bless"],
                        correctAnswer: "Þakka þér"
                    ),
                    QuizQuestion(
                        questionText: "Fill in: ____ daginn!",
                        options: nil,
                        correctAnswer: "Góðan"
                    )
                ]
            ),

            // =========== TOPIC 2: COMMON PHRASES ===========
            Topic(
                name: "Að Kynna Sig, Hluti Tvö",
                englishName: "Introducing Yourself, Part Two",
                lessonDescription: "Build on part one by learning common conversational questions and responses.",
                lessonPages: [
                    LessonPage(
                        title: "Að Spyrja og Svara Spurningum",
                        englishTitle: "Asking and Answering Questions",
                        content: """
                        Nú lærir þú hvernig á að halda áfram samtali eftir að hafa kynnt þig.

                        Dæmi um spurningar og svör:
                        🇮🇸 Hvað heitir þú? – What is your name?
                        🇮🇸 Ég heiti Anna. – My name is Anna.

                        🇮🇸 Hvaðan ert þú? – Where are you from?
                        🇮🇸 Ég er frá Ameríku. – I am from America.

                        🇮🇸 Hvernig hefur þú það? – How are you?
                        🇮🇸 Ég hef það gott/fínt. – I’m doing good/fine.
                        """,
                        englishContent: """
                        Now you will learn how to continue a conversation after introducing yourself.

                        Sample questions and answers:
                        🇮🇸 Hvað heitir þú? – What is your name?
                        🇮🇸 Ég heiti Anna. – My name is Anna.

                        🇮🇸 Hvaðan ert þú? – Where are you from?
                        🇮🇸 Ég er frá Ameríku. – I am from America.

                        🇮🇸 Hvernig hefur þú það? – How are you?
                        🇮🇸 Ég hef það gott/fínt. – I’m doing good/fine.
                        """,
                    ),
                    LessonPage(
                        title: "Æfingasamtal",
                        englishTitle: "Practice Conversation",
                        content: """
                        A: Halló! Hvað heitir þú?
                        B: Ég heiti Anna. Hvað heitir þú?
                        A: Ég heiti Jakob. Gaman að hitta þig!
                        B: Gaman að hitta þig líka!
                        
                        Notaðu þetta samtal til að æfa kveðjur og kynningar.
                        """,
                        englishContent: """
                        A: Hello! What's your name?
                        B: My name is Anna. What's your name?
                        A: My name is Jakob. Nice to meet you!
                        B: Nice to meet you too!

                        Use this conversation to practice greetings and introductions.
                        """,
                    ),
                    LessonPage(
                        title: "Að Tala um Áhugamál",
                        englishTitle: "Talking about Hobbies",
                        content: """
                        Til að segja hvað þér finnst gaman að gera, notar þú:
                        Mér finnst gaman að ... (I like to...)

                        Dæmi:
                        🇮🇸 Mér finnst gaman að spila íþróttir. – I like to play sports.
                        🇮🇸 Mér finnst gaman að lesa. – I like to read.
                        🇮🇸 Mér finnst gaman að elda. – I like to cook.
                        """,
                        englishContent: """
                        To say what you like to do, you use:
                        Mér finnst gaman að ... (I like to...)

                        Examples:
                        🇮🇸 Mér finnst gaman að spila íþróttir. – I like to play sports.
                        🇮🇸 Mér finnst gaman að lesa. – I like to read.
                        🇮🇸 Mér finnst gaman að elda. – I like to cook.
                        """,
                    ),
                    LessonPage(
                        title: "Kurteisi og Tjáning",
                        englishTitle: "Politeness and Expression",
                        content: """
                        Nokkur gagnleg orðasambönd fyrir kurteis samtöl:
                        - Takk kærlega! – Thank you kindly!
                        - Allt í lagi. – It’s okay / all right.
                        - Fyrirgefðu. – Excuse me / I’m sorry.
                        - Geturðu endurtekið þetta? – Can you repeat that?
                        - Ég skil ekki. – I don’t understand.

                        Þegar þú vilt biðja um eitthvað:
                        - Má ég fá vatn? – May I have water?
                        - Viltu hjálpa mér? – Will you help me?
                        """,
                        englishContent: """
                        Some useful phrases for polite conversations:
                        - Takk kærlega! – Thank you kindly!
                        - Allt í lagi. – It’s okay / all right.
                        - Fyrirgefðu. – Excuse me / I’m sorry.
                        - Geturðu endurtekið þetta? – Can you repeat that?
                        - Ég skil ekki. – I don’t understand.
                        
                        When you want to ask for something:
                        - Má ég fá vatn? – May I have water?
                        - Viltu hjálpa mér? – Will you help me?
                        """,
                    ),
                    LessonPage(
                        title: "Æfingasamtal",
                        englishTitle: "Practice Conversation",
                        content: """
                        A: Hvað heitir þú?
                        B: Ég heiti Jón. Hvað heitir þú?
                        A: Ég heiti Sarah. Hvaðan ert þú?
                        B: Ég er frá Kanada. Hvernig hefur þú það?
                        A: Ég hef það fínt. Mér finnst gaman að spila tónlist.
                        """,
                        englishContent: """
                        A: What is your name?
                        B: My name is Jon. What is your name?
                        A: My name is Sarah. Where are you from?
                        B: I'm from Canada. How are you?
                        A: I'm fine. I like playing music.
                        """,
                    )
                ],
                vocabulary: [
                    VocabularyItem(icelandic: "Hvað heitir þú?", english: "What is your name?"),
                    VocabularyItem(icelandic: "Ég heiti...", english: "My name is..."),
                    VocabularyItem(icelandic: "Hvernig hefur þú það?", english: "How are you?"),
                    VocabularyItem(icelandic: "Ég segi gott/fínt", english: "I am good/fine"),
                    VocabularyItem(icelandic: "Hvaðan ert þú?", english: "Where are you from?"),
                    VocabularyItem(icelandic: "Hvað finnst þér gaman að gera?", english: "What do you like to do?"),
                    VocabularyItem(icelandic: "Mér finnst gaman að...", english: "I like to..."),
                    VocabularyItem(icelandic: "Takk kærlega", english: "Thank you kindly"),
                    VocabularyItem(icelandic: "Allt í lagi", english: "All right / Okay"),
                    VocabularyItem(icelandic: "Fyrirgefðu", english: "Excuse me / Sorry"),
                    VocabularyItem(icelandic: "Ég skil ekki", english: "I don’t understand"),
                    VocabularyItem(icelandic: "Má ég fá...", english: "May I have..."),
                    VocabularyItem(icelandic: "Viltu hjálpa mér?", english: "Will you help me?"),
                    VocabularyItem(icelandic: "Ég er frá...", english: "I am from..."),
                    VocabularyItem(icelandic: "Áhugamál", english: "Hobbies / interests")
                ],
                quiz: [
                    QuizQuestion(
                        questionText: "What does 'Hvað heitir þú?' mean?",
                        options: ["What is your name?", "Where are you from?", "How are you?", "See you later"],
                        correctAnswer: "What is your name?"
                    ),
                    QuizQuestion(
                        questionText: "Translate 'Hvernig hefur þú það?'",
                        options: ["How are you?", "What is your name?", "Where are you from?", "See you later"],
                        correctAnswer: "How are you?"
                    ),
                    QuizQuestion(
                        questionText: "What does 'Hvað finnst þér gaman að gera?' mean?",
                        options: ["How are you?", "What do you like to do?", "Where are you from?", "What is your name?"],
                        correctAnswer: "What do you like to do?"
                    ),
                    QuizQuestion(
                        questionText: "Translate: 'Ég heiti Sarah.'",
                        options: ["I am fine.", "I am from Sarah.", "My name is Sarah.", "I am Sarah's friend."],
                        correctAnswer: "My name is Sarah."
                    ),
                    QuizQuestion(
                        questionText: "What does 'Ég skil ekki' mean?",
                        options: ["I don’t know", "I don’t understand", "I don’t like", "I am fine"],
                        correctAnswer: "I don’t understand"
                    ),
                    QuizQuestion(
                        questionText: "Fill in the blank: Mér finnst gaman að _____.",
                        options: nil,
                        correctAnswer: "spila íþróttir"
                    ),
                    QuizQuestion(
                        questionText: "Translate 'Fyrirgefðu'.",
                        options: ["Please", "Sorry / Excuse me", "Thank you", "Goodbye"],
                        correctAnswer: "Sorry / Excuse me"
                    ),
                    QuizQuestion(
                        questionText: "What is the Icelandic for 'May I have...?'",
                        options: ["Má ég fá...", "Get ég...", "Ég vil...", "Ég þarf..."],
                        correctAnswer: "Má ég fá..."
                    ),
                    QuizQuestion(
                        questionText: "Which phrase means 'All right' or 'Okay'?",
                        options: ["Allt í lagi", "Góðan daginn", "Bless", "Velkomin"],
                        correctAnswer: "Allt í lagi"
                    ),
                    QuizQuestion(
                        questionText: "Fill in the blank: Ég er frá _____.",
                        options: nil,
                        correctAnswer: "Kanada"
                    ),
                    QuizQuestion(
                        questionText: "What is 'What is your name?' in Icelandic?",
                        options: ["Hvað heitir þú?", "Hvernig hefur þú það?", "Hvaðan ert þú?", "Hvað finnst þér gaman að gera?"],
                        correctAnswer: "Hvað heitir þú?"
                    ),
                    QuizQuestion(
                        questionText: "Translate 'Ég hef það fínt.'",
                        options: ["I am fine", "I am tired", "I am happy", "I am sad"],
                        correctAnswer: "I am fine"
                    ),
                    QuizQuestion(
                        questionText: "What is 'Excuse me' in Icelandic?",
                        options: ["Fyrirgefðu", "Þakka þér", "Bless", "Nei takk"],
                        correctAnswer: "Fyrirgefðu"
                    ),
                    QuizQuestion(
                        questionText: "Translate 'Ég er frá Ameríku.'",
                        options: ["I am from America", "I am in America", "I go to America", "I live with America"],
                        correctAnswer: "I am from America"
                    ),
                    QuizQuestion(
                        questionText: "What does 'Takk kærlega' mean?",
                        options: ["Thank you kindly", "No problem", "See you soon", "Good evening"],
                        correctAnswer: "Thank you kindly"
                    ),
                    QuizQuestion(
                        questionText: "Fill in the blank: Hvað heitir ____?",
                        options: nil,
                        correctAnswer: "þú"
                    ),
                    QuizQuestion(
                        questionText: "Which response fits 'Hvernig hefur þú það?'",
                        options: ["Ég hef það gott", "Ég heiti Jón", "Ég er frá Kanada", "Ég skil ekki"],
                        correctAnswer: "Ég hef það gott"
                    ),
                    QuizQuestion(
                        questionText: "Translate: 'Mér finnst gaman að elda.'",
                        options: ["I like to cook", "I am cooking", "I am from Iceland", "I love music"],
                        correctAnswer: "I like to cook"
                    ),
                    QuizQuestion(
                        questionText: "What phrase means 'Will you help me?'",
                        options: ["Viltu hjálpa mér?", "Geturðu komið?", "Ég skil ekki", "Takk fyrir"],
                        correctAnswer: "Viltu hjálpa mér?"
                    ),
                    QuizQuestion(
                        questionText: "Which Icelandic word means 'hobbies'?",
                        options: ["Áhugamál", "Bækur", "Vinnustaður", "Fjölskylda"],
                        correctAnswer: "Áhugamál"
                    ),
                    QuizQuestion(
                        questionText: "Translate: 'Ég skil ekki íslensku mjög vel.'",
                        options: ["I don’t understand Icelandic very well", "I speak Icelandic well", "I like Icelandic", "I am from Iceland"],
                        correctAnswer: "I don’t understand Icelandic very well"
                    ),
                    QuizQuestion(
                        questionText: "Fill in: Má ég fá ____?",
                        options: nil,
                        correctAnswer: "vatn"
                    )
                ]
            ),

            // =========== TOPIC 3: ICELANDIC STRUCTURE ===========
            Topic(
                name: "Íslensk Málskipan",
                englishName: "Icelandic Language Structure",
                lessonDescription: "Learn the basic structure of Icelandic words and grammar: genders, cases, and endings.",
                lessonPages: [
                    LessonPage(
                        title: "Kyn",
                        englishTitle: "Genders",
                        content: """
                        Íslenskan hefur þrjú kyn:
                        - Karlkyn (kk) – masculine
                        - Kvenkyn (kvk) – feminine
                        - Hvorugkyn (hvk) – neuter

                        Nokkur dæmi:
                        Maður (man) – kk
                        Kona (woman) – kvk
                        Borð (table) – hvk
                        """,
                        englishContent: """
                        Icelandic has three genders:
                        - Karlkyn (kk) – masculine
                        - Kvenkyn (kvk) – feminine
                        - Hvorugkyn (hvk) – neuter
                        
                        Some examples:
                        Maður (man) – kk
                        Kona (woman) – kvk
                        Borð (table) – hvk
                        """,
                    ),
                    LessonPage(
                        title: "Föll",
                        englishTitle: "Cases",
                        content: """
                        Það eru fjögur föll í íslensku:
                        - Nefnifall (Nominative) – notað fyrir subjects
                        - Þolfall (Accusative) – notað fyrir bein andlag
                        - Þágufall (Dative) – notað fyrir óbein andlag
                        - Eignarfall (Genitive) – notað fyrir eignarfall

                        Dæmi:
                        Ég sé kött (I see a cat) – kött er þolfall.
                        Ég tala við vin minn (I talk to my friend) – vin minn er þolfall.
                        """,
                        englishContent: """
                        There are four cases in Icelandic:
                        - Nefnifall (Nominative) – used for subjects
                        - Þolfall (Accusative) – used for direct objects
                        - Þágufall (Dative) – used for indirect objects
                        - Eignarfall (Genitive) – used for possession
                        
                        Examples:
                        Ég sé kött (I see a cat) – kött is þolfall.
                        Ég tala við vin minn (I talk to my friend) – vin minn is þolfall.
                        """,
                    ),
                    LessonPage(
                        title: "Orðendingar og Beygingar",
                        englishTitle: "Word Endings and Inflections",
                        content: """
                        Algeng orðendingar hjálpa að greina kyn:
                        Karlkyn: -ur, -i, -ll, -nn, -ir
                        Kvenkyn: -a, -un, -ing
                        Hvorugkyn: allt annað (t.d. borð, hús, land)

                        Æfing:
                        Hvaða kyn er orðið 'bíll'? (Karlkyn)
                        Hvaða kyn er orðið 'kona'? (Kvenkyn)
                        Hvaða kyn er orðið 'borð'? (Hvorugkyn)
                        """,
                        englishContent: """
                        Common word endings to help identify gender:
                        Masculine: -ur, -i, -ll, -nn, -ir
                        Feminine: -a, -un, -ing
                        Neuter: allt annað (t.d. borð, hús, land)
                        
                        Exercise:
                        What gender is the word 'bíll'? (Masculine)
                        What gender is the word 'kona'? (Feminine)
                        What gender is the word 'borð'? (Neuter)
                        """,
                    ),
                    LessonPage(
                        title: "Sagnorð og Tíð",
                        englishTitle: "Verbs and Tenses",
                        content: """
                        Sagnir breytast eftir tíð (tense) og persónu:
                        Að vera (to be):
                        Ég er – I am
                        Þú ert – You are
                        Hann/Hún/Það er – He/She/It is
                        Við erum – We are

                        Að fara (to go):
                        Ég fer – I go
                        Þú ferð – You go
                        Við förum – We go
                        """,
                        englishContent: """
                        Verbs can change according to tense and person:
                        Að vera (to be):
                        Ég er – I am
                        Þú ert – You are
                        Hann/Hún/Það er – He/She/It is
                        Við erum – We are
                        
                        Að fara (to go):
                        Ég fer – I go
                        Þú ferð – You go
                        Við förum – We go
                        """,
                    )
                ],
                vocabulary: [
                    VocabularyItem(icelandic: "Karlkyn (kk)", english: "Masculine gender"),
                    VocabularyItem(icelandic: "Kvenkyn (kvk)", english: "Feminine gender"),
                    VocabularyItem(icelandic: "Hvorugkyn (hvk)", english: "Neuter gender"),
                    VocabularyItem(icelandic: "Nefnifall", english: "Nominative case"),
                    VocabularyItem(icelandic: "Þolfall", english: "Accusative case"),
                    VocabularyItem(icelandic: "Þágufall", english: "Dative case"),
                    VocabularyItem(icelandic: "Eignarfall", english: "Genitive case"),
                    VocabularyItem(icelandic: "Sagnorð", english: "Verb"),
                    VocabularyItem(icelandic: "Nafnorð", english: "Noun"),
                    VocabularyItem(icelandic: "Lýsingarorð", english: "Adjective"),
                    VocabularyItem(icelandic: "Kyn", english: "Gender"),
                    VocabularyItem(icelandic: "Fall", english: "Case"),
                    VocabularyItem(icelandic: "Tíð", english: "Tense"),
                    VocabularyItem(icelandic: "Orð", english: "Word"),
                    VocabularyItem(icelandic: "Beyging", english: "Inflection")
                ],
                quiz: [
                    QuizQuestion(
                        questionText: "How many grammatical genders does Icelandic have?",
                        options: ["Two", "Three", "Four", "Five"],
                        correctAnswer: "Three"
                    ),
                    QuizQuestion(
                        questionText: "What gender is 'kona'?",
                        options: ["Karlkyn", "Kvenkyn", "Hvorugkyn", "None"],
                        correctAnswer: "Kvenkyn"
                    ),
                    QuizQuestion(
                        questionText: "Which of these endings is usually masculine?",
                        options: ["-ur", "-a", "-un", "-ing"],
                        correctAnswer: "-ur"
                    ),
                    QuizQuestion(
                        questionText: "Fill in the blank: Ég sé _____. (I see a cat)",
                        options: nil,
                        correctAnswer: "kött"
                    ),
                    QuizQuestion(
                        questionText: "What case is used for direct objects?",
                        options: ["Nefnifall", "Þolfall", "Þágufall", "Eignarfall"],
                        correctAnswer: "Þolfall"
                    ),
                    QuizQuestion(
                        questionText: "Translate 'Ég er nemandi.'",
                        options: ["I am a student", "I have a student", "I am studying", "I teach students"],
                        correctAnswer: "I am a student"
                    ),
                    QuizQuestion(
                        questionText: "Which gender is 'borð'?",
                        options: ["Karlkyn", "Kvenkyn", "Hvorugkyn", "None"],
                        correctAnswer: "Hvorugkyn"
                    ),
                    QuizQuestion(
                        questionText: "What does 'Eignarfall' express?",
                        options: ["Possession", "Movement", "Direction", "Emotion"],
                        correctAnswer: "Possession"
                    ),
                    QuizQuestion(
                        questionText: "Fill in the blank: 'Þú ____ nemandi.'",
                        options: nil,
                        correctAnswer: "ert"
                    ),
                    QuizQuestion(
                        questionText: "Which of these is a verb?",
                        options: ["Maður", "Kona", "Fara", "Borð"],
                        correctAnswer: "Fara"
                    ),
                    QuizQuestion(
                        questionText: "Translate 'Ég fer í skóla.'",
                        options: ["I go to school", "I have school", "I like school", "I study school"],
                        correctAnswer: "I go to school"
                    ),
                    QuizQuestion(
                        questionText: "Which ending is most likely feminine?",
                        options: ["-ur", "-a", "-ir", "-nn"],
                        correctAnswer: "-a"
                    ),
                    QuizQuestion(
                        questionText: "What is the Icelandic word for 'case'?",
                        options: ["Fall", "Tíð", "Kyn", "Orð"],
                        correctAnswer: "Fall"
                    ),
                    QuizQuestion(
                        questionText: "Which case usually marks the subject?",
                        options: ["Nefnifall", "Þolfall", "Þágufall", "Eignarfall"],
                        correctAnswer: "Nefnifall"
                    ),
                    QuizQuestion(
                        questionText: "Fill in: Við ____ glöð. (We are happy)",
                        options: nil,
                        correctAnswer: "erum"
                    ),
                    QuizQuestion(
                        questionText: "What does 'Sagnorð' mean?",
                        options: ["Verb", "Noun", "Adjective", "Pronoun"],
                        correctAnswer: "Verb"
                    ),
                    QuizQuestion(
                        questionText: "Which case is often used after prepositions showing movement?",
                        options: ["Þolfall", "Þágufall", "Eignarfall", "Nefnifall"],
                        correctAnswer: "Þolfall"
                    ),
                    QuizQuestion(
                        questionText: "Translate 'Ég tala við vin minn.'",
                        options: ["I talk to my friend", "I help my friend", "I go with my friend", "I thank my friend"],
                        correctAnswer: "I talk to my friend"
                    ),
                    QuizQuestion(
                        questionText: "Which gender is most likely if a noun ends in '-ing'?",
                        options: ["Kvenkyn", "Karlkyn", "Hvorugkyn", "Mixed"],
                        correctAnswer: "Kvenkyn"
                    ),
                    QuizQuestion(
                        questionText: "Fill in: Hann ____ læknir.",
                        options: nil,
                        correctAnswer: "er"
                    )
                ]
            ),

            // =========== TOPIC 4: NUMBERS ===========
            Topic(
                name: "Tölur",
                englishName: "Numbers",
                lessonDescription: "Learn Icelandic numbers, counting, and how to use them in sentences.",
                lessonPages: [
                    LessonPage(
                        title: "Frá Núll til Tuttugu",
                        englishTitle: "From Zero to Twenty",
                        content: """
                        Byrjum á grunn­tölum:

                        0 – núll  
                        1 – einn/ein/eitt  
                        2 – tveir/tvær/tvö  
                        3 – þrír/þrjár/þrjú  
                        4 – fjórir/fjórar/fjögur  
                        5 – fimm  
                        6 – sex  
                        7 – sjö  
                        8 – átta  
                        9 – níu  
                        10 – tíu  
                        11 – ellefu  
                        12 – tólf  
                        13 – þrettán  
                        14 – fjórtán  
                        15 – fimmtán  
                        16 – sextán  
                        17 – sautján  
                        18 – átján  
                        19 – nítján  
                        20 – tuttugu
                        """,
                        englishContent: """
                        Let's start with the basics:
                        
                        0 – núll  
                        1 – einn/ein/eitt  
                        2 – tveir/tvær/tvö  
                        3 – þrír/þrjár/þrjú  
                        4 – fjórir/fjórar/fjögur  
                        5 – fimm  
                        6 – sex  
                        7 – sjö  
                        8 – átta  
                        9 – níu  
                        10 – tíu  
                        11 – ellefu  
                        12 – tólf  
                        13 – þrettán  
                        14 – fjórtán  
                        15 – fimmtán  
                        16 – sextán  
                        17 – sautján  
                        18 – átján  
                        19 – nítján  
                        20 – tuttugu
                        """,
                    ),
                    LessonPage(
                        title: "Tugir og Hundruð",
                        englishTitle: "Tens and Hundreds",
                        content: """
                        30 – þrjátíu  
                        40 – fjörutíu  
                        50 – fimmtíu  
                        60 – sextíu  
                        70 – sjötíu  
                        80 – áttatíu  
                        90 – níutíu  
                        100 – hundrað  
                        1,000 – þúsund

                        Til að mynda stærri tölur:
                        21 – tuttugu og einn  
                        35 – þrjátíu og fimm  
                        99 – níutíu og níu
                        """,
                        englishContent: """
                        30 – þrjátíu  
                        40 – fjörutíu  
                        50 – fimmtíu  
                        60 – sextíu  
                        70 – sjötíu  
                        80 – áttatíu  
                        90 – níutíu  
                        100 – hundrað  
                        1,000 – þúsund
                        
                        For example, larger numbers:
                        21 – tuttugu og einn  
                        35 – þrjátíu og fimm  
                        99 – níutíu og níu
                        """,
                    ),
                    LessonPage(
                        title: "Notkun Talna",
                        englishTitle: "Use of Numbers",
                        content: """
                        Þegar þú notar tölur með nafnorðum verður tölunni að passa við kyn orðsins.

                        Dæmi:
                        einn stóll (kk) – one chair  
                        ein kona (kvk) – one woman  
                        eitt borð (hvk) – one table

                        Tölur frá tveimur upp í fjögur beygjast líka:
                        tveir stólar – two chairs  
                        tvær konur – two women  
                        tvö borð – two tables
                        """,
                        englishContent: """
                        When you use numbers with nouns, the number must match the gender of the word.
                        
                        Example:
                        einn stóll (kk) – one chair  
                        ein kona (kvk) – one woman  
                        eitt borð (hvk) – one table
                        
                        Numbers from two to four are also inflected:
                        tveir stólar – two chairs  
                        tvær konur – two women  
                        tvö borð – two tables
                        """,
                    ),
                    LessonPage(
                        title: "Æfingar",
                        englishTitle: "Exercises",
                        content: """
                        Æfðu að telja frá 1 til 20 hátt.  
                        Skrifaðu tölurnar 30, 40, 50.  
                        Þýddu:
                        • five books  
                        • two tables  
                        • one woman  
                        """,
                        englishContent: """
                        Practice counting from 1 to 20 aloud. 
                        Write the numbers 30, 40, 50. 
                        Translate:
                        • five books 
                        • two tables 
                        • one woman
                        """,
                    )
                ],
                vocabulary: [
                    VocabularyItem(icelandic: "núl", english: "zero (0)"),
                    VocabularyItem(icelandic: "einn/ein/eitt", english: "one (1)"),
                    VocabularyItem(icelandic: "tveir/tvær/tvö", english: "two (2)"),
                    VocabularyItem(icelandic: "Þrír/þrjár/þrjú", english: "three (3)"),
                    VocabularyItem(icelandic: "fjórir/fjórar/fjögur", english: "four (4)"),
                    VocabularyItem(icelandic: "fimm", english: "five (5)"),
                    VocabularyItem(icelandic: "sex", english: "six (6)"),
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
                    VocabularyItem(icelandic: "fimmtíu", english: "fifty (50)"),
                    VocabularyItem(icelandic: "hundrað", english: "hundred (100)"),
                    VocabularyItem(icelandic: "þúsund", english: "thousand (1000)")
                ],
                quiz: [
                    QuizQuestion(
                        questionText: "What is 'five' in Icelandic?",
                        options: ["Fimm", "Fjórir", "Sex", "Sjö"],
                        correctAnswer: "Fimm"
                    ),
                    QuizQuestion(
                        questionText: "Translate: 'níu'.",
                        options: ["Eight", "Nine", "Ten", "Eleven"],
                        correctAnswer: "Nine"
                    ),
                    QuizQuestion(
                        questionText: "Fill in: þrjátíu og _____. (35)",
                        options: nil,
                        correctAnswer: "fimm"
                    ),
                    QuizQuestion(
                        questionText: "What does 'tuttugu' mean?",
                        options: ["Twelve", "Twenty", "Two hundred", "Thirty"],
                        correctAnswer: "Twenty"
                    ),
                    QuizQuestion(
                        questionText: "Translate 'hundrað'.",
                        options: ["Hundred", "Thousand", "Ten", "Nine"],
                        correctAnswer: "Hundred"
                    ),
                    QuizQuestion(
                        questionText: "What gender form of 'one' fits 'kona'?",
                        options: ["Einn", "Ein", "Eitt", "Enginn"],
                        correctAnswer: "Ein"
                    ),
                    QuizQuestion(
                        questionText: "Which number is 'sautján'?",
                        options: ["17", "19", "15", "18"],
                        correctAnswer: "17"
                    ),
                    QuizQuestion(
                        questionText: "Fill in: Ég á _____ bækur. (two)",
                        options: nil,
                        correctAnswer: "tvær"
                    ),
                    QuizQuestion(
                        questionText: "What is 'þrjátíu'?",
                        options: ["Thirty", "Thirteen", "Three", "Thousand"],
                        correctAnswer: "Thirty"
                    ),
                    QuizQuestion(
                        questionText: "Translate 'tólf'.",
                        options: ["Twelve", "Eleven", "Thirteen", "Fourteen"],
                        correctAnswer: "Twelve"
                    ),
                    QuizQuestion(
                        questionText: "What is 'one hundred'?",
                        options: ["Hundrað", "Þúsund", "Einn", "Tuttugu"],
                        correctAnswer: "Hundrað"
                    ),
                    QuizQuestion(
                        questionText: "Which number means 'seven'?",
                        options: ["Sjö", "Sex", "Átta", "Níu"],
                        correctAnswer: "Sjö"
                    ),
                    QuizQuestion(
                        questionText: "Fill in: tveir _____. (chairs)",
                        options: nil,
                        correctAnswer: "stólar"
                    ),
                    QuizQuestion(
                        questionText: "Translate 'þúsund'.",
                        options: ["One thousand", "One hundred", "One hundred thousand", "Ten"],
                        correctAnswer: "One thousand"
                    ),
                    QuizQuestion(
                        questionText: "What number is 'fimmtán'?",
                        options: ["Fifteen", "Fourteen", "Fifty", "Five"],
                        correctAnswer: "Fifteen"
                    ),
                    QuizQuestion(
                        questionText: "How do you say 21 in Icelandic?",
                        options: ["Tuttugu og einn", "Tuttugu og ein", "Tuttugu og eitt", "All of the above"],
                        correctAnswer: "All of the above"
                    ),
                    QuizQuestion(
                        questionText: "Translate: 'Ég á þrjú borð.'",
                        options: ["I have three tables", "I have two tables", "I see three tables", "I build tables"],
                        correctAnswer: "I have three tables"
                    ),
                    QuizQuestion(
                        questionText: "What is 'fjórir'?",
                        options: ["Four", "Forty", "Fourteen", "Fourth"],
                        correctAnswer: "Four"
                    ),
                    QuizQuestion(
                        questionText: "Fill in: _____ og átta = níu.",
                        options: nil,
                        correctAnswer: "Einn"
                    ),
                    QuizQuestion(
                        questionText: "What number is 'átján'?",
                        options: ["18", "19", "13", "20"],
                        correctAnswer: "18"
                    )
                ]
            ),

            // =========== TOPIC 5: TIME ===========
            Topic(
                name: "Að Segja Tímann",
                englishName: "Telling the Time",
                lessonDescription: "Learn how to tell time and talk about days, hours, and minutes in Icelandic.",
                lessonPages: [
                    LessonPage(
                        title: "Dagar Vikunnar",
                        englishTitle: "Days of the Week",
                        content: """
                        Dagar vikunnar:
                        Mánudagur – Monday  
                        Þriðjudagur – Tuesday  
                        Miðvikudagur – Wednesday  
                        Fimmtudagur – Thursday  
                        Föstudagur – Friday  
                        Laugardagur – Saturday  
                        Sunnudagur – Sunday

                        Dæmi:
                        Ég vinn á mánudögum. – I work on Mondays.
                        Við förum í sund á laugardögum. – We go swimming on Saturdays.
                        """,
                        englishContent: """
                        Days of the Week:
                        Mánudagur – Monday  
                        Þriðjudagur – Tuesday  
                        Miðvikudagur – Wednesday  
                        Fimmtudagur – Thursday  
                        Föstudagur – Friday  
                        Laugardagur – Saturday  
                        Sunnudagur – Sunday

                        Example:
                        Ég vinn á mánudögum. – I work on Mondays.
                        Við förum í sund á laugardögum. – We go swimming on Saturdays.
                        """,
                    ),
                    LessonPage(
                        title: "Tíminn",
                        englishTitle: "The Time",
                        content: """
                        Klukkan er ... – The time is ...
                        Hvað er klukkan? – What time is it?

                        Notkun:
                        Klukkan er eitt. – It’s one o’clock.  
                        Klukkan er hálf tvö. – It’s half past one (literally “half two”).  
                        Klukkan er tuttugu mínútur yfir þrjú. – It’s twenty past three.  
                        Klukkan er tíu mínútur í fjögur. – It’s ten to four.
                        """,
                        englishContent: """
                        Klukkan er ... – The time is ...
                        Hvað er klukkan? – What time is it?

                        Usage:
                        Klukkan er eitt. – It’s one o’clock.  
                        Klukkan er hálf tvö. – It’s half past one (literally “half two”).  
                        Klukkan er tuttugu mínútur yfir þrjú. – It’s twenty past three.  
                        Klukkan er tíu mínútur í fjögur. – It’s ten to four.
                        """,
                    ),
                    LessonPage(
                        title: "Orð um Tíma",
                        englishTitle: "A Word about Time",
                        content: """
                        yfir – past  
                        hálf – half (to the next hour)  
                        í – to (the next hour)  
                        mínúta – minute  
                        sekúnda – second  
                        klukkustund – hour  
                        dagur – day  
                        vika – week  
                        mánuður – month  
                        ár – year

                        Dæmi:
                        Ég vakna klukkan sjö. – I wake up at seven.
                        Við borðum hádegismat klukkan tólf. – We eat lunch at twelve.
                        """,
                        englishContent: """
                        yfir – past  
                        hálf – half (to the next hour)  
                        í – to (the next hour)  
                        mínúta – minute  
                        sekúnda – second  
                        klukkustund – hour  
                        dagur – day  
                        vika – week  
                        mánuður – month  
                        ár – year

                        Examples:
                        Ég vakna klukkan sjö. – I wake up at seven.
                        Við borðum hádegismat klukkan tólf. – We eat lunch at twelve.
                        """,
                    ),
                    LessonPage(
                        title: "Æfingar",
                        englishTitle: "Exercises",
                        content: """
                        1️⃣ Hvað er klukkan núna?  
                        2️⃣ Skrifaðu: 6:15, 7:30, 8:45 á íslensku.  
                        3️⃣ Lýstu deginum þínum á íslensku með orðum eins og 'morgunn', 'hádegi', 'kvöld'.  
                        """,
                        englishContent: """
                        1️⃣ What time is it now? 
                        2️⃣ Write: 6:15, 7:30, 8:45 in Icelandic. 
                        3️⃣ Describe your day in Icelandic with words like 'morning', 'afternoon', 'evening'.
                        """,
                    )
                ],
                vocabulary: [
                    VocabularyItem(icelandic: "Mánudagur", english: "Monday"),
                    VocabularyItem(icelandic: "Þriðjudagur", english: "Tuesday"),
                    VocabularyItem(icelandic: "Miðvikudagur", english: "Wednesday"),
                    VocabularyItem(icelandic: "Fimmtudagur", english: "Thursday"),
                    VocabularyItem(icelandic: "Föstudagur", english: "Friday"),
                    VocabularyItem(icelandic: "Laugardagur", english: "Saturday"),
                    VocabularyItem(icelandic: "Sunnudagur", english: "Sunday"),
                    VocabularyItem(icelandic: "klukkan", english: "the clock / o’clock"),
                    VocabularyItem(icelandic: "yfir", english: "past"),
                    VocabularyItem(icelandic: "í", english: "to (before the hour)"),
                    VocabularyItem(icelandic: "hálf", english: "half (to the next hour)"),
                    VocabularyItem(icelandic: "mínúta", english: "minute"),
                    VocabularyItem(icelandic: "sekúnda", english: "second"),
                    VocabularyItem(icelandic: "klukkustund", english: "hour"),
                    VocabularyItem(icelandic: "dagur", english: "day"),
                    VocabularyItem(icelandic: "vika", english: "week"),
                    VocabularyItem(icelandic: "mánuður", english: "month"),
                    VocabularyItem(icelandic: "ár", english: "year")
                ],
                quiz: [
                    QuizQuestion(
                        questionText: "Translate 'Hvað er klukkan?'",
                        options: ["What time is it?", "Where is the clock?", "It is late", "I am on time"],
                        correctAnswer: "What time is it?"
                    ),
                    QuizQuestion(
                        questionText: "What does 'yfir' mean?",
                        options: ["past", "before", "around", "afterwards"],
                        correctAnswer: "past"
                    ),
                    QuizQuestion(
                        questionText: "Translate: 'Klukkan er hálf fjögur.'",
                        options: ["It’s half past three", "It’s half to three", "It’s four thirty", "It’s four o’clock"],
                        correctAnswer: "It’s half past three"
                    ),
                    QuizQuestion(
                        questionText: "What does 'í' mean when telling time?",
                        options: ["to (before the hour)", "after", "during", "half past"],
                        correctAnswer: "to (before the hour)"
                    ),
                    QuizQuestion(
                        questionText: "Fill in: Klukkan er tuttugu mínútur ____ þrjú.",
                        options: nil,
                        correctAnswer: "yfir"
                    ),
                    QuizQuestion(
                        questionText: "Which day is 'Föstudagur'?",
                        options: ["Friday", "Thursday", "Saturday", "Sunday"],
                        correctAnswer: "Friday"
                    ),
                    QuizQuestion(
                        questionText: "What is 'Mánudagur'?",
                        options: ["Monday", "Tuesday", "Sunday", "Morning"],
                        correctAnswer: "Monday"
                    ),
                    QuizQuestion(
                        questionText: "Translate 'Ég vakna klukkan sjö.'",
                        options: ["I wake up at seven", "I go to bed at seven", "It is seven", "I wake up at seven thirty"],
                        correctAnswer: "I wake up at seven"
                    ),
                    QuizQuestion(
                        questionText: "Fill in: Klukkan er tíu mínútur ____ fjögur.",
                        options: nil,
                        correctAnswer: "í"
                    ),
                    QuizQuestion(
                        questionText: "What is 'klukkustund'?",
                        options: ["hour", "minute", "week", "day"],
                        correctAnswer: "hour"
                    ),
                    QuizQuestion(
                        questionText: "Translate 'dagur'.",
                        options: ["day", "week", "month", "hour"],
                        correctAnswer: "day"
                    ),
                    QuizQuestion(
                        questionText: "What is 'vika'?",
                        options: ["week", "day", "year", "month"],
                        correctAnswer: "week"
                    ),
                    QuizQuestion(
                        questionText: "Translate: 'Við borðum hádegismat klukkan tólf.'",
                        options: ["We eat lunch at twelve", "We eat dinner at twelve", "We go to work at twelve", "We sleep at twelve"],
                        correctAnswer: "We eat lunch at twelve"),
                    QuizQuestion(
                        questionText: "Fill in: Klukkan er hálf ____.",
                        options: nil,
                        correctAnswer: "tíu"
                    ),
                    QuizQuestion(
                        questionText: "What does 'ár' mean?",
                        options: ["year", "month", "day", "week"],
                        correctAnswer: "year"
                    ),
                    QuizQuestion(
                        questionText: "Translate 'Þriðjudagur'.",
                        options: ["Tuesday", "Thursday", "Wednesday", "Monday"],
                        correctAnswer: "Tuesday"
                    ),
                    QuizQuestion(
                        questionText: "Which of these means 'half'?",
                        options: ["hálf", "í", "yfir", "dagur"],
                        correctAnswer: "hálf"
                    ),
                    QuizQuestion(
                        questionText: "Translate 'Klukkan er átta.'",
                        options: ["It’s eight o’clock", "It’s eight minutes", "It’s almost eight", "It’s past eight"],
                        correctAnswer: "It’s eight o’clock"
                    ),
                    QuizQuestion(
                        questionText: "What is 'Sunnudagur'?",
                        options: ["Sunday", "Saturday", "Friday", "Monday"],
                        correctAnswer: "Sunday"
                    ),
                    QuizQuestion(
                        questionText: "Fill in: Ég vinn á _____.",
                        options: nil,
                        correctAnswer: "mánudögum"
                    )
                ]
            )

        ]
    }
}
