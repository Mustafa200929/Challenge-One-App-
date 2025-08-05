//
//  QuestionsData.swift
//  Challenge One App
//
//  Created by Mustafa on 2/6/25.
//

import SwiftUI

enum Categories{
  case communitySupport, environmentAndAnimals,educationAndTechnology, healthAndWellbeing
}

struct Option: Identifiable {
    let id = UUID()
    var text : String
    var category: Categories
    var points: Int
}

struct Question: Identifiable {
    let id = UUID()
    var question: String
    var options: [Option]
}

let questionsData = [
    Question(question: "On a day off, you most enjoy...", options: [
        Option(text: "Guiding a small group through gentle stretches", category: .healthAndWellbeing, points: 4),
        Option(text: "Planning a block‑party or meet‑up with neighbors", category: .communitySupport, points: 4),
        Option(text: "Leading a “trash‑tag hike through a scenic trail", category: .environmentAndAnimals, points: 4),
        Option(text: "Hosting a mini–“how‑to” session on a topic you love", category: .educationAndTechnology, points: 4),
    ]),
    
    Question(
        question: "When your friends need help, you’re the one who...",
        options: [
            Option(text: "Crafts a step‑by‑step cheat‑sheet so they can learn fast", category: .educationAndTechnology, points: 3),
            Option(text: "Checks in on their mood and offers calm conversation", category: .healthAndWellbeing, points: 3),
            Option(text: "Arranges carpools or group rides so everyone can join", category: .communitySupport, points: 3),
            Option(text: "Notices their surroundings and suggests a walk or outdoor break to lift their mood", category: .environmentAndAnimals, points: 3),
        ]
    ),

    Question(
        question: "Which weekend workshop would make you sign up immediately?",
        options: [
            Option(text: "A rapid‑fire intro to a new software tool", category: .educationAndTechnology, points: 2),
            Option(text: "A crash‑course on organizing local events", category: .communitySupport, points: 2),
            Option(text: "A guided session in breathwork and mindfulness", category: .healthAndWellbeing, points: 2),
            Option(text: "A hands‑on clinic in plant and wildlife care", category: .environmentAndAnimals, points: 2),
        ]
    ),

    Question(
        question: "You get most satisfaction from being the person who...",
        options: [
            Option(text: "Makes improvements in someone’s wellbeing", category: .healthAndWellbeing, points: 3),
            Option(text: "Sees something wilted or broken come back to life", category: .environmentAndAnimals, points: 3),
            Option(text: "Turns confusion into “aha!” moments", category: .educationAndTechnology, points: 3),
            Option(text: "Smooths out group logistics so everything runs on time", category: .communitySupport, points: 3),
        ]
    ),

    Question(
        question: "If you could use only one superpower at an event, it would be...",
        options: [
            Option(text: "Eco‑scanner that flags harmful waste", category: .environmentAndAnimals, points: 3),
            Option(text: "Heart‑rate monitor that shares calm vibes", category: .healthAndWellbeing, points: 3),
            Option(text: "Instant group‑photo collage maker", category: .communitySupport, points: 3),
            Option(text: "Mind‑map that turns any note into an interactive lesson", category: .educationAndTechnology, points: 3),
        ]
    ),

    Question(
        question: "Your ideal volunteer shift involves...",
        options: [
            Option(text: "Working 1‑on‑1 with a partner on a specific task", category: .educationAndTechnology, points: 2),
            Option(text: "Leading a small circle in guided movement or talk", category: .healthAndWellbeing, points: 2),
            Option(text: "Rotating among different task‑stations with others", category: .communitySupport, points: 2),
            Option(text: "Spending most of it outdoors, under sun or stars", category: .environmentAndAnimals, points: 2),
        ]
    ),

    Question(
        question: "Your ideal project length is...",
        options: [
            Option(text: "Ongoing wellness workshop series", category: .healthAndWellbeing, points: 3),
            Option(text: "Multi‑week conservation project", category: .environmentAndAnimals, points: 3),
            Option(text: "One‑day community event", category: .communitySupport, points: 3),
            Option(text: "Semester‑long tutoring program", category: .educationAndTechnology, points: 3),
        ]
    ),

    Question(
        question: "Which tool would you most enjoy using?",
        options: [
            Option(text: "A tablet loaded with interactive tutorials", category: .communitySupport, points: 2),
            Option(text: "A soil‑test kit or camera trap", category: .environmentAndAnimals, points: 2),
            Option(text: "A set of resistance bands and a calm playlist", category: .healthAndWellbeing, points: 2),
            Option(text: "A shared whiteboard or community‑board app", category: .educationAndTechnology, points: 2),
        ]
    ),

    Question(
        question: "You’d rather spend a Saturday morning...",
        options: [
            Option(text: "Running a small workshop", category: .educationAndTechnology, points: 3),
            Option(text: "Leading a meditation session", category: .healthAndWellbeing, points: 3),
            Option(text: "Restoring a trail", category: .environmentAndAnimals, points: 3),
            Option(text: "Hosting a local meet‑up", category: .communitySupport, points: 3),
        ]
    ),

    Question(
        question: "Your dream volunteer highlight reel would show you...",
        options: [
            Option(text: "Transforming a student’s learning journey", category: .educationAndTechnology, points: 4),
            Option(text: "Championing community wellness", category: .healthAndWellbeing, points: 4),
            Option(text: "Rehabilitating wildlife", category: .environmentAndAnimals, points: 4),
            Option(text: "Strengthening neighborhood ties", category: .communitySupport, points: 4),
        ]
    )
]
