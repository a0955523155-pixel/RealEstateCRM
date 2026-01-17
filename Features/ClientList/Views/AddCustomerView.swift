import SwiftUI
import FirebaseFirestore

struct AddCustomerView: View {
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var session: SessionStore
    
    // 表單欄位
    @State private var name = ""
    @State private var phone = ""
    @State private var category = "買方"
    @State private var reqRegion = ""
    @State private var minPing = ""
    @State private var maxPing = ""
    @State private var targetPropertyType = "不限"
    
    let categories = ["買方", "賣方", "出租", "租客"]
    let propertyTypes = ["一般住宅", "工業地", "農地", "建地", "廠房"]
    
    var body: some View {
        Form {
            Section(header: Text("基本資料")) {
                TextField("姓名", text: $name)
                TextField("電話", text: $phone)
                    .keyboardType(.phonePad)
                Picker("分類", selection: $category) {
                    ForEach(categories, id: \.self) { Text($0) }
                }
            }
            
            Section(header: Text("需求條件")) {
                TextField("需求區域", text: $reqRegion)
                Picker("需求類型", selection: $targetPropertyType) {
                    Text("不限").tag("不限")
                    ForEach(propertyTypes, id: \.self) { Text($0) }
                }
                HStack {
                    TextField("最小坪", text: $minPing).keyboardType(.decimalPad)
                    Text("~")
                    TextField("最大坪", text: $maxPing).keyboardType(.decimalPad)
                }
            }
            
            Button("儲存資料") {
                saveCustomer()
            }
        }
        .navigationTitle("新增客戶")
    }
    
    func saveCustomer() {
        let db = Firestore.firestore()
        let newCustomer: [String: Any] = [
            "name": name,
            "phone": phone,
            "category": category,
            "status": "new",
            "reqRegion": reqRegion,
            "minPing": minPing,
            "maxPing": maxPing,
            "targetPropertyType": targetPropertyType,
            "owner": session.currentUser?.username ?? "",
            "ownerName": session.currentUser?.name ?? "",
            "companyCode": session.currentUser?.companyCode ?? "",
            "createdAt": Date().ISO8601Format(), // 需處理日期格式
            "lastContact": Date().ISO8601Format()
        ]
        
        db.collection("artifacts").document("YOUR_APP_ID").collection("public").document("data").collection("customers")
            .addDocument(data: newCustomer) { error in
                if error == nil {
                    presentationMode.wrappedValue.dismiss()
                }
            }
    }
}