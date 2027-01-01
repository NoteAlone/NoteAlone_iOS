//
//  ChatReply.swift
//  NoteAlone
//
//  Created by h2e on 1/1/27.
//

struct ChatReply: Equatable, Sendable {
    let message: ChatMessage
    let shouldShowCrisisGuide: Bool
}
