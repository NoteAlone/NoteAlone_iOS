//
//  ChatViewModelTests.swift
//  NoteAlone
//
//  Created by h2e on 1/1/27.
//

@testable import NoteAlone
import Testing

@MainActor
struct ChatViewModelTests {
    private struct SampleError: Error {}
    private let reply = ChatReply(
        message: ChatMessage(id: "reply", sender: .character, text: "그랬구나"),
        shouldShowCrisisGuide: false,
    )

    @Test func `답을 기다리는 동안에는 다시 보내지 않는다`() async {
        let repository = SpyChatRepository(result: .success(reply))
        let viewModel =
            ChatViewModel(sendMessageUseCase: SendMessageUseCase(repository: repository))

        viewModel.draft = "첫 번째"
        repository.onSend = {
            repository.onSend = nil
            viewModel.draft = "두 번째"
            await viewModel.send()
        }

        await viewModel.send()

        #expect(repository.sentTexts == ["첫 번째"])
    }

    @Test func `보낸 글은 답이 오기 전에 바로 보인다`() async {
        let repository = SpyChatRepository(result: .success(reply))
        let viewModel =
            ChatViewModel(sendMessageUseCase: SendMessageUseCase(repository: repository))

        viewModel.draft = "오늘 산책했어"
        repository.onSend = {
            #expect(viewModel.messages.map(\.text) == ["오늘 산책했어"])

            #expect(viewModel.draft.isEmpty)
        }

        await viewModel.send()

        #expect(viewModel.messages.map(\.text) == ["오늘 산책했어", "그랬구나"])
    }

    @Test func `실패하면 쓴 글이 남고 [다시 보내기]는 같은 글을 보낸다`() async {
        let repository = SpyChatRepository(result: .failure(SampleError()))
        let viewModel =
            ChatViewModel(sendMessageUseCase: SendMessageUseCase(repository: repository))

        viewModel.draft = "오늘 산책했어"
        await viewModel.send()

        #expect(viewModel.messages.map(\.text) == ["오늘 산책했어"])
        #expect(viewModel.errorMessage != nil)

        repository.result = .success(reply)
        await viewModel.retry()

        #expect(repository.sentTexts == ["오늘 산책했어", "오늘 산책했어"])
        #expect(viewModel.errorMessage == nil)
    }

    @Test func `실패한 글이 남아 있으면 새 글을 보내지 않는다`() async {
        let repository = SpyChatRepository(result: .failure(SampleError()))
        let viewModel =
            ChatViewModel(sendMessageUseCase: SendMessageUseCase(repository: repository))

        viewModel.draft = "첫 번째"
        await viewModel.send()

        repository.result = .success(reply)
        viewModel.draft = "두 번째"
        await viewModel.send()

        #expect(repository.sentTexts == ["첫 번째"])
        #expect(viewModel.draft == "두 번째")

        await viewModel.retry()

        #expect(repository.sentTexts == ["첫 번째", "첫 번째"])
        #expect(viewModel.canSend)
    }

    @Test func `위험 신호가 있는 답에는 109 안내가 붙는다`() async {
        let crisisReply = ChatReply(message: reply.message, shouldShowCrisisGuide: true)
        let repository = SpyChatRepository(result: .success(crisisReply))
        let viewModel =
            ChatViewModel(sendMessageUseCase: SendMessageUseCase(repository: repository))

        viewModel.draft = "힘들어"
        await viewModel.send()

        #expect(viewModel.crisisGuideMessageIDs == ["reply"])
    }
}
