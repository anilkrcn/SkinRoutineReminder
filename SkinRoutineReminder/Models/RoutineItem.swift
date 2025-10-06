//
//  RoutineItem.swift
//  SkinRoutineReminder
//
//  Created by Anıl Karacan on 6.10.2025.
//


import Foundation

struct RoutineItem: Identifiable {
    let id = UUID()
    var productName: String
    var timeOfDay: String
    var isCompleted: Bool
}
