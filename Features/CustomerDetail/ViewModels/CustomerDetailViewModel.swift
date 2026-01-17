import Foundation
import Combine

class CustomerDetailViewModel: ObservableObject {
    @Published var currentCustomer: Customer
    @Published var allCustomers: [Customer] = []
    @Published var matchedObjects: [Customer] = []
    
    init(customer: Customer, allData: [Customer]) {
        self.currentCustomer = customer
        self.allCustomers = allData
        calculateMatches()
    }
    
    func calculateMatches() {
        let isSeller = ["賣方", "出租", "出租方"].contains(currentCustomer.category)
        
        self.matchedObjects = allCustomers.filter { item in
            let itemIsSeller = ["賣方", "出租", "出租方"].contains(item.category)
            
            // ------------------------------------------
            // 模式 A: 我是買方，我要找案件 (item 是賣方)
            // ------------------------------------------
            if !isSeller {
                if !itemIsSeller { return false } // 只找案件
                
                // 1. 類別對應
                if currentCustomer.category.contains("買") && !item.category.contains("賣") && !item.category.contains("售") { return false }
                
                // 2. 區域 (比對 實際區域 與 歸檔區域)
                if let buyerRegion = currentCustomer.reqRegion?.trimmingCharacters(in: .whitespaces), !buyerRegion.isEmpty {
                    let itemReal = item.reqRegion?.trimmingCharacters(in: .whitespaces) ?? ""
                    let itemFolder = item.assignedRegion?.trimmingCharacters(in: .whitespaces) ?? ""
                    
                    if itemReal != buyerRegion && itemFolder != buyerRegion { return false }
                }
                
                // 3. 類型
                if let targetType = currentCustomer.targetPropertyType, targetType != "不限" {
                    if let itemType = item.propertyType, itemType != targetType { return false }
                    if item.propertyType == nil { return false } // 沒填類型的案件視為不符
                }
                
                // 4. 坪數
                let minPing = Double(currentCustomer.minPing ?? "0") ?? 0
                let maxPing = Double(currentCustomer.maxPing ?? "0") ?? 0
                
                if minPing > 0 || maxPing > 0 {
                    let itemLand = Double(item.landPing ?? "0") ?? 0
                    let itemBuild = Double(item.buildPing ?? "0") ?? 0
                    let itemSize = max(itemLand, itemBuild)
                    
                    if minPing > 0 && itemSize < minPing { return false }
                    if maxPing > 0 && itemSize > maxPing { return false }
                }
                
                return true
            }
            
            // ------------------------------------------
            // 模式 B: 我是賣方，我要找買方 (item 是買方)
            // ------------------------------------------
            else {
                if itemIsSeller { return false } // 只找買方
                
                // 邏輯同上，反向操作... (此處省略部分重複代碼以節省篇幅)
                // 您可以照著 React 的邏輯直接翻譯
                
                return true
            }
        }
    }
}