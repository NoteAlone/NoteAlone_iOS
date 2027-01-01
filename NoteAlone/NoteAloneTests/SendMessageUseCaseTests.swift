//
//  SendMessageUseCaseTests.swift
//  NoteAlone
//
//  Created by h2e on 1/1/27.
//

@testable import NoteAlone
import Testing

@MainActor
struct SendMessageUseCaseTests {
    private let reply = ChatReply(
        message: ChatMessage(id: "reply", sender: .character, text: "그랬구나."),
        shouldShowCrisisGuide: false,
    )

    @Test func `앞뒤 공백을 지우고 보낸다`() async throws {
        let repository = SpyChatRepository(result: .success(reply))
        let useCase = SendMessageUseCase(repository: repository)
        let result = try await useCase.execute(" 오늘 산책했어\n")

        #expect(result == reply)
        #expect(repository.sentTexts == ["오늘 산책했어"])
    }

    @Test func `빈 글은 보내지 않는다`() async {
        let repository = SpyChatRepository(result: .success(reply))
        let useCase = SendMessageUseCase(repository: repository)

        await #expect(throws: ChatError.emptyMessage) {
            try await useCase.execute(" \n ")
        }
        #expect(repository.sentTexts.isEmpty)
    }
}
