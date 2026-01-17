import SwiftUI

struct CustomerDetailView: View {
    @StateObject var viewModel: CustomerDetailViewModel
    @State private var selectedTab = 0 // 0: 資料, 1: 紀錄, 2: 配對
    
    // 初始化時注入 ViewModel
    init(customer: Customer, allData: [Customer]) {
        _viewModel = StateObject(wrappedValue: CustomerDetailViewModel(customer: customer, allData: allData))
    }
    
    var body: some View {
        VStack {
            // 分頁切換器
            Picker("Tab", selection: $selectedTab) {
                Text("基本資料").tag(0)
                Text("配對 (\(viewModel.matchedObjects.count))").tag(1)
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding()
            
            ScrollView {
                if selectedTab == 0 {
                    // 基本資料區塊
                    VStack(alignment: .leading, spacing: 16) {
                        InfoRow(icon: "phone", label: "電話", value: viewModel.currentCustomer.phone)
                        InfoRow(icon: "dollarsign.circle", label: "預算/開價", value: "\(viewModel.currentCustomer.value ?? viewModel.currentCustomer.totalPrice ?? "0") 萬")
                        InfoRow(icon: "map", label: "區域", value: viewModel.currentCustomer.reqRegion ?? viewModel.currentCustomer.assignedRegion ?? "未填寫")
                        
                        if let min = viewModel.currentCustomer.minPing, let max = viewModel.currentCustomer.maxPing {
                            InfoRow(icon: "ruler", label: "需求坪數", value: "\(min) ~ \(max) 坪")
                        }
                    }
                    .padding()
                    
                } else {
                    // 智慧配對區塊
                    LazyVStack(spacing: 12) {
                        if viewModel.matchedObjects.isEmpty {
                            Text("沒有符合條件的物件")
                                .foregroundColor(.gray)
                                .padding(.top, 40)
                        } else {
                            ForEach(viewModel.matchedObjects) { item in
                                MatchCardView(item: item)
                            }
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationTitle(viewModel.currentCustomer.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

// 輔助視圖：資料列
struct InfoRow: View {
    let icon: String
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 24)
            VStack(alignment: .leading) {
                Text(label).font(.caption).foregroundColor(.gray)
                Text(value).font(.body)
            }
        }
    }
}

// 輔助視圖：配對卡片
struct MatchCardView: View {
    let item: Customer
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(item.caseName ?? item.name)
                    .font(.headline)
                Text("\(item.assignedRegion ?? "") | \(item.propertyType ?? "未分類")")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            Spacer()
            VStack(alignment: .trailing) {
                Text("$\(item.totalPrice ?? "0")萬")
                    .font(.headline)
                    .foregroundColor(.green)
                Text("\(item.landPing ?? "0")坪")
                    .font(.caption)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}