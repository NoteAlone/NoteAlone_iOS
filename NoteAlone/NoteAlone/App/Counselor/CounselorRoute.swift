enum CounselorRoute: Hashable {
    case reservationDetail(counselingID: String)
    case receivedMaterials(counselingID: String)
    case receivedDiary(counselingID: String, materialID: String)
}
