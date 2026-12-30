//
//  UserRoute.swift
//  NoteAlone
//
//  Created by h2e on 12/30/26.
//

enum UserRoute: Hashable {
    // MARK: - 일기

    case diaryDraft
    case diaryWriting
    case continuedChat
    case calendar
    case diaryDetail(diaryID: String)
    case diaryConversation(diaryID: String)

    // MARK: - 상담

    case counselorDetail(counselorID: String)
    case reservation(counselorID: String)
    case counselingList
    case counselingDetail(counselingID: String)
    case materialSelection(counselingID: String)
    case materialPreview(counselingID: String)

    // MARK: - My

    case accountSettings
    case withdrawal
}
