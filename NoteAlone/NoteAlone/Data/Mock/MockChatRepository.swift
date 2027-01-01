//
//  MockChatRepository.swift
//  NoteAlone
//
//  Created by h2e on 1/1/27.
//

#if DEBUG
    import Foundation

    struct MockChatRepository {
        enum Scenario {
            case reply
            case crisisGuide
            case failure
        }

        private let scenario: Scenario

        init(scenario: Scenario) {
            self.scenario = scenario
        }

        private func makeReply(_ text: String, shouldShowCrisisGuide: Bool) -> ChatReply {
            let message = ChatMessage(id: UUID().uuidString, sender: .character, text: text)

            return ChatReply(message: message, shouldShowCrisisGuide: shouldShowCrisisGuide)
        }
    }

    extension MockChatRepository: ChatRepository {
        func send(_ text: String) async throws -> ChatReply {
            try await Task.sleep(for: .seconds(1))

            switch scenario {
            case .reply: return makeReply("그랬군요. 조금 더 들려줄래요?", shouldShowCrisisGuide: false)
            case .crisisGuide: return makeReply(
                    "많이 힘들었겠어요. 말해 줘서 고마워요.",
                    shouldShowCrisisGuide: true,
                )
            case .failure: throw URLError(.notConnectedToInternet)
            }
        }
    }
#endif
