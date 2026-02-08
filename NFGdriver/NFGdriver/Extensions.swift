import SwiftUI

extension Color {
    static let nfgBlue = Color(red: 71/255, green: 140/255, blue: 201/255)
    static let nfgDarkBlue = Color(red: 41/255, green: 110/255, blue: 171/255)
    static let nfgLightBlue = Color(red: 91/255, green: 160/255, blue: 221/255)
    
    // Dark mode colors
    static let darkModeBg = Color(red: 28/255, green: 28/255, blue: 30/255)
    static let darkModeSecondaryBg = Color(red: 44/255, green: 44/255, blue: 46/255)
    
    // Environment-aware colors
    static func backgroundColor(for colorScheme: ColorScheme) -> Color {
        colorScheme == .dark ? darkModeBg : .white
    }
    
    static func secondaryBackgroundColor(for colorScheme: ColorScheme) -> Color {
        colorScheme == .dark ? darkModeSecondaryBg : Color(.systemGray6)
    }
    
    static func textColor(for colorScheme: ColorScheme) -> Color {
        colorScheme == .dark ? .white : .primary
    }
    
    static func secondaryTextColor(for colorScheme: ColorScheme) -> Color {
        colorScheme == .dark ? .gray : .gray
    }
}

extension Font {
    static func baskervilleMedium(size: CGFloat) -> Font {
        .custom("Baskerville", size: size)
    }
    
    static func baskervilleSemiBold(size: CGFloat) -> Font {
        .custom("Baskerville-SemiBold", size: size)
    }
}

// Modern minimal button style
struct ModernButtonStyle: ButtonStyle {
    let isPrimary: Bool
    @Environment(\.colorScheme) var colorScheme
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 17, weight: .bold))
            .frame(maxWidth: .infinity, minHeight: 50)
            .foregroundColor(isPrimary ? .white : .nfgBlue)
            .background(
                RoundedRectangle(cornerRadius: 25)
                    .fill(isPrimary ? Color.nfgBlue : Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 25)
                            .stroke(Color.nfgBlue, lineWidth: isPrimary ? 0 : 1)
                    )
            )
            .opacity(configuration.isPressed ? 0.8 : 1.0)
            .padding(.horizontal)
    }
}

extension View {
    func primaryButtonStyle() -> some View {
        self.buttonStyle(ModernButtonStyle(isPrimary: true))
    }
    
    func secondaryButtonStyle() -> some View {
        self.buttonStyle(ModernButtonStyle(isPrimary: false))
    }
} 