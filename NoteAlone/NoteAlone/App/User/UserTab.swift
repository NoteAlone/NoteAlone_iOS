//
//  UserTab.swift
//  NoteAlone
//
//  Created by h2e on 12/30/26.
//

enum UserTab: CaseIterable {
    case diary
    case report
    case counseling
    case my

    var title: String {
        switch self {
        case .diary: "일기"
        case .report: "리포트"
        case .counseling: "상담"
        case .my: "My"
        }
    }

    var systemImage: String {
        switch self {
        case .diary: "book"
        case .report: "chart.bar"
        case .counseling: "bubble.left.and.bubble.right"
        case .my: "person"
        }
    }
}
