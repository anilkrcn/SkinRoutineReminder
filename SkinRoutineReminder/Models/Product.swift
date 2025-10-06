//
//  Product.swift
//  SkinRoutineReminder
//
//  Created by Anıl Karacan on 6.10.2025.
//


import Foundation

struct Product: Identifiable {
    let id = UUID()
    var name: String
    var category: String
    var instructions: String
}