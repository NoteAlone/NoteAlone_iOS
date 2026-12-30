//
//  CounselorRoute.swift
//  NoteAlone
//
//  Created by h2e on 12/30/26.
//

enum CounselorRoute: Hashable {
    case reservationDetail(counselingID: String)
    case receivedMaterials(counselingID: String)
    case receivedDiary(counselingID: String, materialID: String)
}
