import Foundation
import FirebaseFirestore

class LoginViewModel: ObservableObject {
    @Published var username = ""
    @Published var password = ""
    @Published var isLoading = false
    @Published var errorMessage = ""
    
    private let db = Firestore.firestore()
    
    func login(completion: @escaping (AppUser?) -> Void) {
        guard !username.isEmpty, !password.isEmpty else {
            errorMessage = "請輸入帳號密碼"
            return
        }
        
        isLoading = true
        errorMessage = ""
        
        // 對應 React 的 handleLogin 邏輯
        db.collection("artifacts").document("YOUR_APP_ID") // 請填入您 React 裡的 appId
            .collection("public").document("data").collection("app_users")
            .whereField("username", isEqualTo: username)
            .getDocuments { snapshot, error in
                self.isLoading = false
                
                guard let documents = snapshot?.documents, !documents.isEmpty else {
                    self.errorMessage = "帳號不存在"
                    return
                }
                
                // 比對密碼 (簡易版)
                for doc in documents {
                    let data = doc.data()
                    if let pwd = data["password"] as? String, pwd == self.password {
                        // 登入成功，轉換資料
                        let user = AppUser(
                            id: doc.documentID,
                            username: data["username"] as? String ?? "",
                            name: data["name"] as? String ?? "未知",
                            role: data["role"] as? String ?? "user",
                            companyCode: data["companyCode"] as? String ?? ""
                        )
                        completion(user)
                        return
                    }
                }
                
                self.errorMessage = "密碼錯誤"
            }
    }
}