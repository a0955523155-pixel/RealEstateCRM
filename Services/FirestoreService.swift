import Foundation
import FirebaseFirestore

class FirestoreService: ObservableObject {
    private let db = Firestore.firestore()
    
    func fetchCustomers(companyCode: String, completion: @escaping ([Customer]) -> Void) {
        db.collection("artifacts").document("YOUR_APP_ID").collection("public").document("data").collection("customers")
            .whereField("companyCode", isEqualTo: companyCode)
            .addSnapshotListener { querySnapshot, error in
                guard let documents = querySnapshot?.documents else {
                    print("Error fetching documents: \(error!)")
                    return
                }
                
                let customers = documents.compactMap { document -> Customer? in
                    try? document.data(as: Customer.self)
                }
                completion(customers)
            }
    }
}