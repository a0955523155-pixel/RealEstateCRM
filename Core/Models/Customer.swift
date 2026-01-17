import Foundation
import FirebaseFirestoreSwift // 需透過 SPM 安裝 FirebaseFirestore

struct Customer: Identifiable, Codable {
    @DocumentID var id: String? // Firebase 自動產生的 ID
    var name: String
    var phone: String
    var category: String // "買方", "賣方", "出租"...
    var status: String
    var owner: String
    var ownerName: String
    var companyCode: String
    
    // 需求與物件欄位
    var reqRegion: String? // 買方需求區域
    var assignedRegion: String? // 賣方歸檔區域
    var propertyType: String? // 物件類型/需求類型
    var targetPropertyType: String? // 買方指定類型
    
    // 價格與坪數 (使用 Double 方便計算)
    var totalPrice: String? // 建議轉為 Double，這裡先用 String 保持與 React 一致
    var value: String?      // 預算
    var minPing: String?
    var maxPing: String?
    var landPing: String?
    var buildPing: String?
    
    var caseName: String?
    var createdAt: String? // 或使用 Date 類型
    
    // 方便計算的屬性
    var safeBudget: Double {
        return Double(value?.replacingOccurrences(of: ",", with: "") ?? "0") ?? 0
    }
    
    var safePrice: Double {
        return Double(totalPrice?.replacingOccurrences(of: ",", with: "") ?? "0") ?? 0
    }
}