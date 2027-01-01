//
//  DIContainer.swift
//  NoteAlone
//
//  Created by h2e on 1/1/27.
//

@MainActor
final class DIContainer {
    private lazy var chatRepository: any ChatRepository = {
        #if DEBUG
            MockChatRepository(scenario: .reply)
        #else
            // TODO: API 형식이 정해지면 DefaultChatRepository로 바꾸기
            fatalError("ChatRepository 구현이 아직 없음")
        #endif
    }()

    func makeChatViewModel() -> ChatViewModel {
        ChatViewModel(sendMessageUseCase: SendMessageUseCase(repository: chatRepository))
    }
}
