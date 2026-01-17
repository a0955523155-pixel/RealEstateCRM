import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            ClientListView()
                .tabItem {
                    Label("客戶列表", systemImage: "list.bullet")
                }
            
            DashboardView() // 下面會建立
                .tabItem {
                    Label("後台", systemImage: "chart.pie.fill")
                }
            
            SettingsView() // 下面會建立
                .tabItem {
                    Label("設定", systemImage: "gear")
                }
        }
    }
}