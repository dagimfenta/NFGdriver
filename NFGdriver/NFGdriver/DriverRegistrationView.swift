import SwiftUI
import FirebaseFirestore

struct DriverRegistrationView: View {
    @Environment(\.colorScheme) var colorScheme
    @StateObject private var firebaseService = FirebaseService.shared
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var phoneNumber = ""
    @State private var email = ""
    @State private var password = ""
    @State private var showError = false
    @State private var errorMessage = ""
    @State private var isRegistered = false
    @State private var isKeyboardPreloaded = false
    @State private var isLoading = false
    
    private func validateAndRegister() {
        // Basic validation
        if firstName.isEmpty || lastName.isEmpty || phoneNumber.isEmpty || email.isEmpty || password.isEmpty {
            errorMessage = "Please fill in all fields"
            showError = true
            return
        }
        
        // Email format validation
        if !email.contains("@") || !email.contains(".") {
            errorMessage = "Please enter a valid email address"
            showError = true
            return
        }
        
        // Phone number validation
        do {
            phoneNumber = try PhoneNumberUtils.validateAndNormalize(phoneNumber)
        } catch PhoneNumberError.invalidLength {
            errorMessage = "Phone number must be 10 digits"
            showError = true
            return
        } catch PhoneNumberError.invalidCharacters {
            errorMessage = "Phone number can only contain numbers and a leading +"
            showError = true
            return
        } catch {
            errorMessage = "Please enter a valid phone number"
            showError = true
            return
        }
        
        // Password validation (at least 6 characters)
        if password.count < 6 {
            errorMessage = "Password must be at least 6 characters long"
            showError = true
            return
        }
        
        isLoading = true
        showError = false
        errorMessage = ""
        
        Task {
            do {
                try await firebaseService.signUp(
                    email: email,
                    password: password,
                    firstName: firstName,
                    lastName: lastName,
                    phoneNumber: phoneNumber
                )
                isRegistered = true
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
                
                // Registration form
                VStack(spacing: 24) {
                    // First Name Field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("First Name")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.nfgBlue)
                        TextField("", text: $firstName)
                            .font(.system(size: 17, weight: .regular))
                            .textContentType(.givenName)
                            .autocapitalization(.words)
                            .padding(.vertical, 12)
                            .overlay(
                                Rectangle()
                                    .frame(height: 1)
                                    .foregroundColor(.gray.opacity(0.3))
                                    .offset(y: 16)
                            )
                    }
                    
                    // Last Name Field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Last Name")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.nfgBlue)
                        TextField("", text: $lastName)
                            .font(.system(size: 17, weight: .regular))
                            .textContentType(.familyName)
                            .autocapitalization(.words)
                            .padding(.vertical, 12)
                            .overlay(
                                Rectangle()
                                    .frame(height: 1)
                                    .foregroundColor(.gray.opacity(0.3))
                                    .offset(y: 16)
                            )
                    }
                    
                    // Phone Number Field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Phone Number")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.nfgBlue)
                        TextField("", text: $phoneNumber)
                            .font(.system(size: 17, weight: .regular))
                            .textContentType(.telephoneNumber)
                            .keyboardType(.phonePad)
                            .padding(.vertical, 12)
                            .overlay(
                                Rectangle()
                                    .frame(height: 1)
                                    .foregroundColor(.gray.opacity(0.3))
                                    .offset(y: 16)
                            )
                    }
                    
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
                            .textContentType(.newPassword)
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
                    
                    // Register Button
                    Button(action: validateAndRegister) {
                        HStack {
                            if isLoading {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                    .padding(.trailing, 8)
                            }
                            Text(isLoading ? "Creating Account..." : "Create Account")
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
        .fullScreenCover(isPresented: $isRegistered) {
            DriverHomeView(
                driverName: firstName,
                fullName: "\(firstName) \(lastName)",
                email: email,
                phoneNumber: phoneNumber
            )
        }
    }
} 