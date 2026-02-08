import SwiftUI

struct ProfileView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    @AppStorage("notificationsEnabled") private var notificationsEnabled = true
    @Environment(\.presentationMode) var presentationMode
    @Environment(\.colorScheme) var systemColorScheme
    
    let userName: String
    let userEmail: String
    let userPhone: String
    
    var body: some View {
        VStack(spacing: 20) {
            // Header section with user info
            VStack(spacing: 15) {
                Text(userName)
                    .font(.baskervilleMedium(size: 20))
                    .foregroundColor(.nfgBlue)
                Text(userEmail)
                    .font(.baskervilleMedium(size: 16))
                    .foregroundColor(.secondaryTextColor(for: isDarkMode ? .dark : .light))
            }
            .padding(.top, 40)
            .padding(.bottom, 20)
            
            // Menu Options
            VStack(spacing: 0) {
                NavigationLink(destination: ProfileDetailsView(userName: userName, userEmail: userEmail, userPhone: userPhone).preferredColorScheme(isDarkMode ? .dark : .light)) {
                    MenuRow(icon: "person", title: "My Profile")
                }
                
                Divider()
                    .padding(.horizontal)
                    .background(isDarkMode ? Color.darkModeBg : Color.white)
                
                MenuRow(icon: "bell", title: "Notifications", showToggle: true, isToggled: $notificationsEnabled)
                
                Divider()
                    .padding(.horizontal)
                    .background(isDarkMode ? Color.darkModeBg : Color.white)
                
                MenuRow(icon: "moon", title: "Dark Mode", showToggle: true, isToggled: $isDarkMode)
                
                Divider()
                    .padding(.horizontal)
                    .background(isDarkMode ? Color.darkModeBg : Color.white)
                
                NavigationLink(destination: SupportView()) {
                    MenuRow(icon: "questionmark.circle", title: "Support / Help")
                }
                
                Divider()
                    .padding(.horizontal)
                    .background(isDarkMode ? Color.darkModeBg : Color.white)
                
                NavigationLink(destination: RoleSelectionView()
                    .navigationBarHidden(true)
                    .onAppear { isDarkMode = false }) {
                    MenuRow(icon: "arrow.right.square", title: "Log Out")
                }
            }
            .background(Color.secondaryBackgroundColor(for: isDarkMode ? .dark : .light))
            .cornerRadius(12)
            .padding(.horizontal)
            
            Spacer()
        }
        .background(Color.backgroundColor(for: isDarkMode ? .dark : .light))
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
}

struct ProfileDetailsView: View {
    @Environment(\.presentationMode) var presentationMode
    @Environment(\.colorScheme) var colorScheme
    
    let userName: String
    let userEmail: String
    let userPhone: String
    
    private var formattedPhone: String {
        do {
            let normalizedPhone = try PhoneNumberUtils.validateAndNormalize(userPhone)
            return PhoneNumberUtils.formatForDisplay(normalizedPhone)
        } catch {
            return userPhone // Fallback to original if invalid
        }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Header with close button
            HStack {
                Spacer()
                Button(action: {
                    presentationMode.wrappedValue.dismiss()
                }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 20, weight: .light))
                        .foregroundColor(.secondaryTextColor(for: colorScheme))
                }
                .padding()
            }
            
            // Profile info header
            VStack(alignment: .leading, spacing: 4) {
                Text(userName)
                    .font(.baskervilleMedium(size: 28))
                    .foregroundColor(.nfgBlue)
                Text(userEmail)
                    .font(.baskervilleMedium(size: 16))
                    .foregroundColor(.secondaryTextColor(for: colorScheme))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            
            // Profile details list
            VStack(spacing: 0) {
                ProfileDetailRow(title: "Name", value: userName)
                Divider().background(Color.backgroundColor(for: colorScheme))
                ProfileDetailRow(title: "Email account", value: userEmail)
                Divider().background(Color.backgroundColor(for: colorScheme))
                ProfileDetailRow(title: "Mobile number", value: formattedPhone)
            }
            .background(Color.secondaryBackgroundColor(for: colorScheme))
            .cornerRadius(12)
            .padding()
            
            Spacer()
        }
        .navigationBarHidden(true)
        .background(Color.backgroundColor(for: colorScheme))
    }
}

struct ProfileDetailRow: View {
    let title: String
    let value: String
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        HStack {
            Text(title)
                .font(.baskervilleMedium(size: 17))
                .foregroundColor(.secondaryTextColor(for: colorScheme))
            Spacer()
            Text(value)
                .font(.baskervilleMedium(size: 17))
                .foregroundColor(.textColor(for: colorScheme))
        }
        .padding(.vertical, 16)
        .padding(.horizontal)
        .background(Color.backgroundColor(for: colorScheme))
    }
}

struct SettingsView: View {
    @Binding var isDarkMode: Bool
    @Binding var notificationsEnabled: Bool
    
    var body: some View {
        List {
            Section {
                Toggle("Enable Notifications", isOn: $notificationsEnabled)
                Toggle("Dark Mode", isOn: $isDarkMode)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle("Settings")
    }
}

struct SupportView: View {
    @Environment(\.colorScheme) var colorScheme
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        VStack(spacing: 0) {
            // Header with close button
            HStack {
                Spacer()
                Button(action: {
                    presentationMode.wrappedValue.dismiss()
                }) {
                    Image(systemName: "xmark")
                        .foregroundColor(.secondaryTextColor(for: colorScheme))
                        .font(.system(size: 20, weight: .medium))
                }
                .padding()
            }
            
            ScrollView {
                VStack(spacing: 25) {
                    // Contact Section
                    VStack(alignment: .leading, spacing: 0) {
                        Text("Contact")
                            .font(.baskervilleMedium(size: 17))
                            .foregroundColor(.secondaryTextColor(for: colorScheme))
                            .padding(.horizontal)
                            .padding(.bottom, 8)
                        
                        VStack(spacing: 0) {
                            Link(destination: URL(string: "mailto:support@nfglogistics.com")!) {
                                HStack {
                                    Text("Email Support")
                                        .font(.baskervilleMedium(size: 17))
                                        .foregroundColor(.textColor(for: colorScheme))
                                    Spacer()
                                    Text("support@nfglogistics.com")
                                        .font(.baskervilleMedium(size: 17))
                                        .foregroundColor(.nfgBlue)
                                }
                                .padding()
                                .background(Color.backgroundColor(for: colorScheme))
                            }
                            
                            Divider()
                                .background(Color.backgroundColor(for: colorScheme))
                            
                            Link(destination: URL(string: "tel:+1865290322")!) {
                                HStack {
                                    Text("Phone Support")
                                        .font(.baskervilleMedium(size: 17))
                                        .foregroundColor(.textColor(for: colorScheme))
                                    Spacer()
                                    Text("+1 865-290-322")
                                        .font(.baskervilleMedium(size: 17))
                                        .foregroundColor(.nfgBlue)
                                }
                                .padding()
                                .background(Color.backgroundColor(for: colorScheme))
                            }
                        }
                        .background(Color.secondaryBackgroundColor(for: colorScheme))
                        .cornerRadius(12)
                        .padding(.horizontal)
                    }
                    
                    // Help Topics Section
                    VStack(alignment: .leading, spacing: 0) {
                        Text("Help Topics")
                            .font(.baskervilleMedium(size: 17))
                            .foregroundColor(.secondaryTextColor(for: colorScheme))
                            .padding(.horizontal)
                            .padding(.bottom, 8)
                        
                        VStack(spacing: 0) {
                            NavigationLink(destination: FAQView(topic: "Submitting Receipts")) {
                                HStack {
                                    Text("How to Submit Receipts")
                                        .font(.baskervilleMedium(size: 17))
                                        .foregroundColor(.textColor(for: colorScheme))
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .foregroundColor(.secondaryTextColor(for: colorScheme))
                                }
                                .padding()
                            }
                            
                            Divider()
                                .background(Color.backgroundColor(for: colorScheme))
                            
                            NavigationLink(destination: FAQView(topic: "Status Meanings")) {
                                HStack {
                                    Text("Understanding Status Updates")
                                        .font(.baskervilleMedium(size: 17))
                                        .foregroundColor(.textColor(for: colorScheme))
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .foregroundColor(.secondaryTextColor(for: colorScheme))
                                }
                                .padding()
                            }
                            
                            Divider()
                                .background(Color.backgroundColor(for: colorScheme))
                            
                            NavigationLink(destination: FAQView(topic: "General FAQ")) {
                                HStack {
                                    Text("Frequently Asked Questions")
                                        .font(.baskervilleMedium(size: 17))
                                        .foregroundColor(.textColor(for: colorScheme))
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .foregroundColor(.secondaryTextColor(for: colorScheme))
                                }
                                .padding()
                            }
                        }
                        .background(Color.secondaryBackgroundColor(for: colorScheme))
                        .cornerRadius(12)
                        .padding(.horizontal)
                    }
                }
                .padding(.top, 20)
            }
        }
        .navigationBarHidden(true)
        .background(Color.backgroundColor(for: colorScheme))
    }
}

struct FAQView: View {
    let topic: String
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // This would be populated with actual FAQ content
                Text("Help content for: \(topic)")
                    .font(.baskervilleMedium(size: 16))
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle(topic)
    }
} 