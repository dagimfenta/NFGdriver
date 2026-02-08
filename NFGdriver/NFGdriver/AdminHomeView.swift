import SwiftUI
import FirebaseFirestore

struct AdminHomeView: View {
    @Environment(\.colorScheme) var colorScheme
    @StateObject private var firebaseService = FirebaseService.shared
    @State private var showingProfile = false
    @State private var showingNotifications = false
    @State private var showingDriverList = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.backgroundColor(for: colorScheme).ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Header with logo
                    Image("nfg-logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 150)
                        .padding(.top, 20)
                        .padding(.bottom, 30)
                    
                    // Menu Options
                    VStack(spacing: 0) {
                        // Profile Button
                        Button(action: {
                            showingProfile = true
                        }) {
                            MenuRow(icon: "person.fill", title: "My Profile")
                        }
                        
                        Divider()
                            .padding(.horizontal)
                            .background(Color.backgroundColor(for: colorScheme))
                        
                        // Notifications Button
                        Button(action: {
                            showingNotifications = true
                        }) {
                            MenuRow(icon: "bell.fill", title: "Notifications")
                        }
                        
                        Divider()
                            .padding(.horizontal)
                            .background(Color.backgroundColor(for: colorScheme))
                        
                        // Driver List Button
                        Button(action: {
                            showingDriverList = true
                        }) {
                            MenuRow(icon: "list.bullet", title: "Driver List")
                        }
                        
                        Divider()
                            .padding(.horizontal)
                            .background(Color.backgroundColor(for: colorScheme))
                        
                        // Logout Button
                        Button(action: {
                            try? firebaseService.signOut()
                        }) {
                            MenuRow(icon: "arrow.right.square.fill", title: "Log Out")
                        }
                    }
                    .background(Color.secondaryBackgroundColor(for: colorScheme))
                    .cornerRadius(12)
                    .padding(.horizontal)
                    
                    Spacer()
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showingProfile) {
                AdminProfileView()
            }
            .sheet(isPresented: $showingNotifications) {
                AdminNotificationsView()
            }
            .sheet(isPresented: $showingDriverList) {
                DriverListView()
            }
        }
    }
} 