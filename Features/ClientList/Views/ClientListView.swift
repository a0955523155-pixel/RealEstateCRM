import SwiftUI

struct ClientListView: View {
    @StateObject var viewModel = ClientListViewModel()
    @EnvironmentObject var session: SessionStore
    
    var body: some View {
        NavigationStack {
            List(viewModel.filteredCustomers) { customer in
                // 點擊跳轉到詳情頁
                NavigationLink(destination: CustomerDetailView(customer: customer, allData: viewModel.customers)) {
                    HStack {
                        // 類型標籤 (圓形)
                        ZStack {
                            Circle()
                                .fill(customer.category.contains("賣") || customer.category.contains("出租") ? Color.orange.opacity(0.2) : Color.blue.opacity(0.2))
                                .frame(width: 40, height: 40)
                            Text(customer.name.prefix(1))
                                .font(.headline)
                                .foregroundColor(customer.category.contains("賣") ? .orange : .blue)
                        }
                        
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(customer.name)
                                    .font(.headline)
                                Text(customer.category)
                                    .font(.caption2)
                                    .padding(4)
                                    .background(Color.gray.opacity(0.1))
                                    .cornerRadius(4)
                            }
                            // 顯示案件名稱或案場
                            Text((customer.caseName?.isEmpty == false ? customer.caseName : customer.reqRegion) ?? "")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        
                        Spacer()
                        
                        // 狀態
                        Text(customer.status)
                            .font(.caption)
                            .padding(6)
                            .background(Color.blue.opacity(0.1))
                            .foregroundColor(.blue)
                            .cornerRadius(8)
                    }
                }
            }
            .navigationTitle("客戶列表")
            .searchable(text: $viewModel.searchText)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(destination: AddCustomerView()) { // 下一步建立
                        Image(systemName: "plus")
                    }
                }
            }
            .onAppear {
                if let code = session.currentUser?.companyCode {
                    viewModel.fetchCustomers(companyCode: code)
                }
            }
        }
    }
}