import SwiftUI

struct AdminProfileView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    @AppStorage("notificationsEnabled") private var notificationsEnabled = true
    @Environment(\.presentationMode) var presentationMode
    @Environment(\.colorScheme) var systemColorScheme
    @State private var showingProfileDetails = false
    @State private var showingRoleSelection = false
    
    let userName = "Napi"
    let userEmail = "admin@nfglogistics.net"
    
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
                Button(action: {
                    showingProfileDetails = true
                }) {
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
                
                Button(action: {
                    showingRoleSelection = true
                }) {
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
        .sheet(isPresented: $showingProfileDetails) {
            AdminProfileDetailsView()
        }
        .fullScreenCover(isPresented: $showingRoleSelection) {
            RoleSelectionView()
        }
    }
}

struct AdminProfileDetailsView: View {
    @Environment(\.presentationMode) var presentationMode
    @Environment(\.colorScheme) var colorScheme
    
    let userEmail = "admin@nfglogistics.net"
    let userName = "Napi"
    let userPhone = "+1 (629) 345-8606"  // NFG support number
    let userLocation = "USA"
    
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
                Divider().background(Color.backgroundColor(for: colorScheme))
                ProfileDetailRow(title: "Location", value: userLocation)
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
