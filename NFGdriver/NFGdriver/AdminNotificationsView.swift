import SwiftUI
import FirebaseFirestore

struct AdminNotificationsView: View {
    @Environment(\.colorScheme) var colorScheme
    @Environment(\.presentationMode) var presentationMode
    @StateObject private var firebaseService = FirebaseService.shared
    @State private var notifications: [Notification] = []
    @State private var isLoading = true
    
    var body: some View {
        ZStack {
            Color.backgroundColor(for: colorScheme).ignoresSafeArea()
            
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
                
                // Title
                Text("Notifications")
                    .font(.baskervilleMedium(size: 28))
                    .foregroundColor(.nfgBlue)
                    .padding(.bottom, 20)
                
                if isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .nfgBlue))
                } else if notifications.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "bell.slash")
                            .font(.system(size: 40))
                            .foregroundColor(.gray)
                        Text("No notifications")
                            .font(.system(size: 17, weight: .medium))
                            .foregroundColor(.gray)
                    }
                } else {
                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(notifications) { notification in
                                NotificationRow(notification: notification)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
            }
        }
        .navigationBarHidden(true)
        .onAppear {
            loadNotifications()
        }
    }
    
    private func loadNotifications() {
        guard let userId = firebaseService.currentUser?.uid else { return }
        
        let db = Firestore.firestore()
        db.collection("notifications")
            .whereField("adminId", isEqualTo: userId)
            .order(by: "timestamp", descending: true)
            .addSnapshotListener { snapshot, error in
                if let error = error {
                    print("Error fetching notifications: \(error)")
                    return
                }
                
                guard let documents = snapshot?.documents else { return }
                
                notifications = documents.compactMap { document -> Notification? in
                    let data = document.data()
                    return Notification(
                        id: document.documentID,
                        title: data["title"] as? String ?? "",
                        message: data["message"] as? String ?? "",
                        timestamp: (data["timestamp"] as? Timestamp)?.dateValue() ?? Date(),
                        isRead: data["isRead"] as? Bool ?? false
                    )
                }
                
                isLoading = false
            }
    }
}

struct Notification: Identifiable {
    let id: String
    let title: String
    let message: String
    let timestamp: Date
    let isRead: Bool
}

struct NotificationRow: View {
    let notification: Notification
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(notification.title)
                    .font(.system(size: 17, weight: .bold))
                    .foregroundColor(.textColor(for: colorScheme))
                
                Spacer()
                
                Text(notification.timestamp, style: .relative)
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
            }
            
            Text(notification.message)
                .font(.system(size: 15))
                .foregroundColor(.secondaryTextColor(for: colorScheme))
                .lineLimit(2)
        }
        .padding()
        .background(Color.secondaryBackgroundColor(for: colorScheme))
        .cornerRadius(12)
    }
} 