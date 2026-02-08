import SwiftUI
import FirebaseFirestore

struct DriverSignInView: View {
    @Environment(\.colorScheme) var colorScheme
    @StateObject private var firebaseService = FirebaseService.shared
    @State private var email = ""
    @State private var password = ""
    @State private var showError = false
    @State private var errorMessage = ""
    @State private var isAuthenticated = false
    @State private var isKeyboardPreloaded = false
    @State private var isLoading = false
    
    // User data for authenticated session
    @State private var firstName = ""
    @State private var fullName = ""
    @State private var phoneNumber = ""
    
    private func validateAndSignIn() {
        isLoading = true
        showError = false
        errorMessage = ""
        
        Task {
            do {
                try await firebaseService.signIn(email: email, password: password)
                
                // Get user data from Firestore
                let db = Firestore.firestore()
                if let userId = firebaseService.currentUser?.uid {
                    let userDoc = try await db.collection("users").document(userId).getDocument()
                    if let userData = userDoc.data() {
                        firstName = userData["firstName"] as? String ?? ""
                        fullName = userData["fullName"] as? String ?? ""
                        phoneNumber = userData["phoneNumber"] as? String ?? ""
                        isAuthenticated = true
                    }
                }
            } catch {
                showError = true
                errorMessage = error.localizedDescription
            }
            isLoading = false
        }
    }
    
    var body: some View {
        ZStack {
            Color.backgroundColor(for: colorScheme).ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Logo
                Image("nfg-logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200)
                    .padding(.top, 60)
                    .padding(.bottom, 40)
                
                // Sign in form
                VStack(spacing: 24) {
                    // Email Field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Email")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.nfgBlue)
                        TextField("", text: $email)
                            .font(.system(size: 17, weight: .regular))
                            .textContentType(.emailAddress)
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                            .padding(.vertical, 12)
                            .overlay(
                                Rectangle()
                                    .frame(height: 1)
                                    .foregroundColor(.gray.opacity(0.3))
                                    .offset(y: 16)
                            )
                    }
                    
                    // Password Field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Password")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.nfgBlue)
                        SecureField("", text: $password)
                            .font(.system(size: 17, weight: .regular))
                            .textContentType(.password)
                            .padding(.vertical, 12)
                            .overlay(
                                Rectangle()
                                    .frame(height: 1)
                                    .foregroundColor(.gray.opacity(0.3))
                                    .offset(y: 16)
                            )
                    }
                    
                    if showError {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .font(.system(size: 14, weight: .medium))
                            .multilineTextAlignment(.center)
                            .padding(.top, 8)
                    }
                    
                    // Sign In Button
                    Button(action: validateAndSignIn) {
                        HStack {
                            if isLoading {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                    .padding(.trailing, 8)
                            }
                            Text(isLoading ? "Signing in..." : "Sign In")
                                .font(.system(size: 17, weight: .bold))
                        }
                    }
                    .primaryButtonStyle()
                    .disabled(isLoading)
                    .padding(.top, 32)
                }
                .padding(.horizontal, 24)
                
                Spacer()
            }
            
            // Hidden keyboard preloader
            if !isKeyboardPreloaded {
                KeyboardPreloader()
                    .frame(width: 0, height: 0)
                    .onAppear {
                        isKeyboardPreloaded = true
                    }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .fullScreenCover(isPresented: $isAuthenticated) {
            DriverHomeView(
                driverName: firstName,
                fullName: fullName,
                email: email,
                phoneNumber: phoneNumber
            )
        }
    }
} 