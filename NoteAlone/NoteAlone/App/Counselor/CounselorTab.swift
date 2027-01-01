//
//  CounselorTab.swift
//  NoteAlone
//
//  Created by h2e on 12/30/26.
//

enum CounselorTab: CaseIterable {
    case reservation
    case availableTime
    case profile

    var title: String {
        switch self {
        case .reservation: "예약"
        case .availableTime: "가능한 시간"
        case .profile: "내 소개"
        }
    }

    var systemImage: String {
        switch self {
        case .reservation: "calendar"
        case .availableTime: "clock"
        case .profile: "person"
        }
    }
}
