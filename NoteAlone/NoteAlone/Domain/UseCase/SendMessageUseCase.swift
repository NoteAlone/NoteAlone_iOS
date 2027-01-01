//
//  SendMessageUseCase.swift
//  NoteAlone
//
//  Created by h2e on 1/1/27.
//

import Foundation

struct SendMessageUseCase: Sendable {
    private let repository: any ChatRepository
    
    init(repository: any ChatRepository) {
        self.repository = repository
    }
    
    func execute(_ text: String) async throws -> ChatReply {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            throw ChatError.emptyMessage
        }
        
        return try await repository.send(trimmed)
    }
}
