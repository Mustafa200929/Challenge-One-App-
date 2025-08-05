//
//  Events.swift
//  Challenge One App
//
//  Created by Meagan Sim on 31/5/25.
//
//
import SwiftUI

struct Events: Identifiable {
    let id = UUID()
    var startDate = Date()
    var endDate = Date()
    
    var selectedImageData: [Data]?
    
    var eventTitle = ""
    var location = ""
    var organisation = ""
    var reflection = ""
    var feeling = 0
    var hours = 0
}
