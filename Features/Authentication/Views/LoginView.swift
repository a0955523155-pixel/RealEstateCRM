import SwiftUI

struct LoginView: View {
    @StateObject var viewModel = LoginViewModel()
    @EnvironmentObject var session: SessionStore
    
    var body: some View {
        VStack(spacing: 20) {
            Text("房仲管理系統")
                .font(.largeTitle)
                .bold()
                .padding(.bottom, 40)
            
            TextField("帳號", text: $viewModel.username)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .textInputAutocapitalization(.never)
            
            SecureField("密碼", text: $viewModel.password)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            if !viewModel.errorMessage.isEmpty {
                Text(viewModel.errorMessage)
                    .foregroundColor(.red)
                    .font(.caption)
            }
            
            Button(action: {
                viewModel.login { user in
                    if let user = user {
                        session.login(user: user)
                    }
                }
            }) {
                if viewModel.isLoading {
                    ProgressView()
                } else {
                    Text("登入")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }
        }
        .padding()
    }
}