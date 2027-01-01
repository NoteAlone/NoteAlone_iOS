//
//  ChatView.swift
//  NoteAlone
//
//  Created by h2e on 1/1/27.
//

import SwiftUI

struct ChatView: View {
    @State private var viewModel: ChatViewModel

    private let onCalendarTap: () -> Void
    private let onOrganizeDiaryTap: () -> Void
    private let onWriteDiaryTap: () -> Void
    private let bottomID = "bottom"

    init(
        viewModel: ChatViewModel,
        onCalendarTap: @escaping () -> Void,
        onOrganizeDiaryTap: @escaping () -> Void,
        onWriteDiaryTap: @escaping () -> Void,
    ) {
        _viewModel = State(initialValue: viewModel)
        self.onCalendarTap = onCalendarTap
        self.onOrganizeDiaryTap = onOrganizeDiaryTap
        self.onWriteDiaryTap = onWriteDiaryTap
    }

    var body: some View {
        VStack(spacing: 0) {
            messageListView
            bottomButtonsView

            Divider()

            inputBarView
        }
        .navigationTitle("일기")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("캘린더", systemImage: "calendar", action: onCalendarTap)
            }
        }
    }

    private var messageListView: some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(viewModel.messages) { message in
                        messageView(message)

                        if viewModel.crisisGuideMessageIDs.contains(message.id) {
                            crisisGuideView
                        }
                    }

                    if viewModel.isSending {
                        characterBubbleView("…")
                            .accessibilityLabel("답을 준비하고 있어요")
                    }

                    Color.clear
                        .frame(height: 1)
                        .id(bottomID)
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 20)
            }
            .scrollDismissesKeyboard(.interactively)
            .onChange(of: viewModel.isSending) {
                withAnimation { proxy.scrollTo(bottomID, anchor: .bottom) }
            }
        }
    }

    private var crisisGuideView: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("자살예방상담전화 109")
                .font(.callout.bold())

            Text("24시간 언제든 이야기할 수 있어요.")
                .font(.footnote)
                .foregroundStyle(.secondary)

            if let url = URL(string: "tel:109") {
                Link(destination: url) {
                    Text("109 전화하기")
                        .font(.subheadline.bold())
                        .foregroundStyle(Color(.systemBackground))
                        .frame(maxWidth: .infinity, minHeight: 50)
                        .background(Color.primary, in: .rect(cornerRadius: 12))
                }
            }
        }
        .padding(16)
        .overlay {
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.primary, lineWidth: 1.5)
        }
    }

    private var bottomButtonsView: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let errorMessage = viewModel.errorMessage {
                retryView(errorMessage)
            }

            HStack(spacing: 8) {
                diaryButton("일기로 정리하기", action: onOrganizeDiaryTap)
                    .disabled(!viewModel.canOrganizeDiary)

                diaryButton("직접 쓰기", action: onWriteDiaryTap)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 24)
        .padding(.top, 12)
        .padding(.bottom, 20)
    }

    private var inputBarView: some View {
        HStack(alignment: .bottom, spacing: 8) {
            TextField("이야기를 적어 줘", text: $viewModel.draft, axis: .vertical)
                .font(.subheadline)
                .lineLimit(1 ... 5)
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .frame(minHeight: 44)
                .background(Color(.secondarySystemBackground), in: .rect(cornerRadius: 22))

            sendButton
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 10)
    }

    private var sendButton: some View {
        Button(action: sendButtonDidTap) {
            Text("보내기")
                .font(.footnote.bold())
                .foregroundStyle(viewModel.canSend ? Color(.systemBackground) : Color.secondary)
                .padding(.horizontal, 14)
                .frame(minHeight: 44)
                .background(
                    viewModel.canSend ? Color.primary : Color(.systemGray5),
                    in: .rect(cornerRadius: 10),
                )
        }
        .buttonStyle(.plain)
        .disabled(!viewModel.canSend)
    }

    @ViewBuilder
    private func messageView(_ message: ChatMessage) -> some View {
        switch message.sender {
        case .user:
            userBubbleView(message.text)
        case .character:
            characterBubbleView(message.text)
        }
    }

    private func userBubbleView(_ text: String) -> some View {
        HStack(spacing: 0) {
            Spacer(minLength: 40)

            Text(text)
                .font(.subheadline)
                .foregroundStyle(Color(.systemBackground))
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(Color.primary, in: .rect(cornerRadius: 14))
        }
    }

    private func characterBubbleView(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 8) {
            Circle()
                .fill(Color(.systemGray4))
                .frame(width: 32, height: 32)
                .accessibilityHidden(true)

            Text(text)
                .font(.subheadline)
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(Color(.secondarySystemBackground), in: .rect(cornerRadius: 14))

            Spacer(minLength: 40)
        }
    }

    private func retryView(_ errorMessage: String) -> some View {
        HStack(spacing: 12) {
            Text(errorMessage)
                .font(.footnote)

            Spacer()

            Button(action: retryButtonDidTap) {
                Text("다시 보내기")
                    .font(.footnote.bold())
                    .frame(minHeight: 44)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 14)
        .overlay {
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.primary)
        }
    }

    private func diaryButton(_ title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.footnote.bold())
                .padding(.horizontal, 14)
                .frame(minHeight: 44)
                .overlay {
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color(.systemGray4))
                }
                .contentShape(.rect)
        }
        .buttonStyle(.plain)
    }

    private func sendButtonDidTap() {
        Task { await viewModel.send() }
    }

    private func retryButtonDidTap() {
        Task { await viewModel.retry() }
    }
}
