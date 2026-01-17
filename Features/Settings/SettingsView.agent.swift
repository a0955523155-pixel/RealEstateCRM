import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var session: SessionStore
    
    var body: some View {
        Form {
            Section(header: Text("帳號資訊")) {
                Text(session.currentUser?.name ?? "未知")
                Text(session.currentUser?.companyCode ?? "無公司代碼")
            }
            
            Section {
                Button("登出") {
                    session.logout()
                }
                .foregroundColor(.red)
            }
        }
    }
}