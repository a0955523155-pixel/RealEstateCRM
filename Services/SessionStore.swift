import Foundation
import Combine

class SessionStore: ObservableObject {
    @Published var isLoggedIn: Bool = false
    @Published var currentUser: AppUser?
    
    // 這裡可以加入 UserDefaults 來記住登入狀態
    func login(user: AppUser) {
        self.currentUser = user
        self.isLoggedIn = true
    }
    
    func logout() {
        self.currentUser = nil
        self.isLoggedIn = false
    }
}

struct AppUser: Codable, Identifiable {
    var id: String?
    var username: String
    var name: String
    var role: String
    var companyCode: String
}