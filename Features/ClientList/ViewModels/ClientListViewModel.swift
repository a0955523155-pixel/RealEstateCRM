import Foundation
import FirebaseFirestore
import FirebaseFirestoreSwift

class ClientListViewModel: ObservableObject {
    @Published var customers: [Customer] = []
    @Published var searchText = ""
    
    private let db = Firestore.firestore()
    
    var filteredCustomers: [Customer] {
        if searchText.isEmpty { return customers }
        return customers.filter { $0.name.contains(searchText) || $0.phone.contains(searchText) }
    }
    
    func fetchCustomers(companyCode: String) {
        // 對應 React 的 ClientsView useEffect
        db.collection("artifacts").document("YOUR_APP_ID").collection("public").document("data").collection("customers")
            .whereField("companyCode", isEqualTo: companyCode)
            .addSnapshotListener { snapshot, error in
                guard let documents = snapshot?.documents else { return }
                
                self.customers = documents.compactMap { doc -> Customer? in
                    try? doc.data(as: Customer.self)
                }
                // 依照最後聯絡時間排序
                self.customers.sort { ($0.lastContact ?? "") > ($1.lastContact ?? "") }
            }
    }
}