//
//  SpyChatRepository.swift
//  NoteAlone
//
//  Created by h2e on 1/1/27.
//

@testable import NoteAlone

@MainActor
final class SpyChatRepository {
    private(set) var sentTexts: [String] = []
    var result: Result<ChatReply, any Error>
    var onSend: (() async -> Void)?
    
    init(result: Result<ChatReply, any Error>) {
        self.result = result
    }
}

extension SpyChatRepository: ChatRepository {
    func send(_ text: String) async throws -> ChatReply {
        sentTexts.append(text)
        await onSend?()
        return try result.get()
    }
}
