//
//  ChatMessage.swift
//  NoteAlone
//
//  Created by h2e on 1/1/27.
//

struct ChatMessage: Identifiable, Equatable, Sendable {
    enum Sender: Sendable {
        case user
        case character
    }
    
    let id: String
    let sender: Sender
    let text: String
}
