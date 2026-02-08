import SwiftUI

struct MenuRow: View {
    let icon: String
    let title: String
    var showToggle: Bool = false
    var isToggled: Binding<Bool>? = nil
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.system(size: 22))
                .foregroundColor(.nfgBlue)
                .frame(width: 30)
            
            Text(title)
                .font(.baskervilleMedium(size: 18))
                .foregroundColor(.textColor(for: colorScheme))
            
            Spacer()
            
            if showToggle, let isToggled = isToggled {
                Toggle("", isOn: isToggled)
            } else if !showToggle {
                Image(systemName: "chevron.right")
                    .foregroundColor(.secondaryTextColor(for: colorScheme))
            }
        }
        .padding()
        .background(Color.backgroundColor(for: colorScheme))
    }
} 