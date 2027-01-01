//
//  ChatViewModel.swift
//  NoteAlone
//
//  Created by h2e on 1/1/27.
//

import Foundation
import Observation

@Observable
final class ChatViewModel {
    private(set) var messages: [ChatMessage] = []
    private(set) var crisisGuideMessageIDs: Set<String> = []
    private(set) var isSending = false
    private(set) var errorMessage: String?
    
    var draft = ""
    var canSend: Bool {
        !isSending && !trimmedDraft.isEmpty
    }

    var canOrganizeDiary: Bool {
        messages.contains { $0.sender == .user }
    }
    
    private var unansweredText: String?
    private var trimmedDraft: String {
        draft.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    private let sendMessageUseCase: SendMessageUseCase
    
    init(sendMessageUseCase: SendMessageUseCase) {
        self.sendMessageUseCase = sendMessageUseCase
    }
    
    func send() async {
        guard canSend else { return }
        
        let text = trimmedDraft
        
        messages.append(ChatMessage(id: UUID().uuidString, sender: .user, text: text))
        draft = ""
        await requestReply(to: text)
    }
    
    func retry() async {
        guard !isSending, let unansweredText else { return }

        await requestReply(to: unansweredText)
    }

    private func requestReply(to text: String) async {
        isSending = true
        errorMessage = nil
        unansweredText = text
        defer { isSending = false }
        
        do {
            let reply = try await sendMessageUseCase.execute(text)
            
            messages.append(reply.message)
            if reply.shouldShowCrisisGuide {
                crisisGuideMessageIDs.insert(reply.message.id)
            }
            unansweredText = nil
        } catch {
            errorMessage = "답을 받지 못했어요"
        }
    }
}
