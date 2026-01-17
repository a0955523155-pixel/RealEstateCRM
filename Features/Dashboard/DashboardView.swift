import SwiftUI

struct DashboardView: View {
    var body: some View {
        VStack {
            Text("後台儀表板")
                .font(.title)
                .padding()
            
            // 這裡可以加入圖表或統計數字
            HStack(spacing: 20) {
                StatCard(title: "總業績", value: "$0")
                StatCard(title: "成交數", value: "0")
            }
            .padding()
            
            Spacer()
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    var body: some View {
        VStack {
            Text(title).font(.caption).foregroundColor(.gray)
            Text(value).font(.title).bold()
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(10)
    }
}