//
//  ChatRepository.swift
//  NoteAlone
//
//  Created by h2e on 1/1/27.
//

protocol ChatRepository: Sendable {
    func send(_ text: String) async throws -> ChatReply
}
