import SwiftUI

struct SettingsView: View {
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                HStack {
                    Button(action: { presentationMode.wrappedValue.dismiss() }) {
                        Image(systemName: "arrow.left")
                            .font(.system(size: 20))
                            .foregroundColor(.white)
                    }
                    Spacer()
                    Text("Settings")
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    Spacer()
                    Image(systemName: "arrow.left").foregroundColor(.clear)
                }
                .padding()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Profile Section
                        VStack(spacing: 12) {
                            Circle()
                                .fill(Color.cardBackground)
                                .frame(width: 80, height: 80)
                                .overlay(
                                    Image(systemName: "person.fill")
                                        .font(.system(size: 30))
                                        .foregroundColor(.textGray)
                                )
                            
                            Text("shreyaspatiljcb@gmail.com")
                                .font(.headline)
                                .foregroundColor(.white)
                        }
                        .padding(.top, 20)
                        
                        // Menu List
                        VStack(spacing: 0) {
                            SettingsRow(icon: "paintpalette.fill", title: "Appearance")
                            Divider().background(Color.textGray.opacity(0.2))
                            SettingsRow(icon: "doc.text.fill", title: "Legal & Privacy")
                            Divider().background(Color.textGray.opacity(0.2))
                            SettingsRow(icon: "lock.fill", title: "Export Wallet")
                        }
                        .background(Color.appBackground)
                        
                        // Sign Out Button
                        Button(action: {}) {
                            Text("Sign out")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.appRed)
                                .cornerRadius(12)
                        }
                        .padding(.horizontal)
                        
                        // Social Icons
                        HStack(spacing: 40) {
                            Image(systemName: "globe")
                            Image(systemName: "bird")
                            Image(systemName: "paperplane")
                        }
                        .font(.system(size: 24))
                        .foregroundColor(.textGray)
                        .padding(.top, 20)
                    }
                }
            }
        }
        .navigationBarHidden(true)
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    
    var body: some View {
        Button(action: {}) {
            HStack(spacing: 16) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundColor(.textGray)
                    .frame(width: 24)
                
                Text(title)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14))
                    .foregroundColor(.textGray)
            }
            .padding()
        }
    }
}
