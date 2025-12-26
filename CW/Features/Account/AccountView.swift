import SwiftUI

struct AccountView: View {
    @State private var selectedTab = "Creations"
    @State private var searchText = ""
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                VStack(spacing: 24) {
                    // Header
                    HStack {
                        Button(action: {}) {
                            Image(systemName: "clock")
                                .font(.system(size: 20))
                                .foregroundColor(.textGray)
                                .padding(10)
                                .background(Color.cardBackground)
                                .clipShape(Circle())
                        }
                        
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.textGray)
                            TextField("Search tokens...", text: $searchText)
                                .foregroundColor(.white)
                        }
                        .padding(10)
                        .background(Color.cardBackground)
                        .cornerRadius(20)
                    }
                    .padding(.horizontal)
                    .padding(.top, 10)
                    
                    // Balance
                    Text("$0.00")
                        .font(.system(size: 48, weight: .bold))
                        .foregroundColor(.white)
                    
                    // Action Buttons
                    HStack(spacing: 32) {
                        ActionButton(icon: "arrow.up", label: "Send")
                        ActionButton(icon: "arrow.down", label: "Receive")
                        ActionButton(icon: "square.and.arrow.down", label: "Deposit")
                        ActionButton(icon: "arrow.up.square", label: "Withdraw")
                    }
                    
                    // Sub-Tabs
                    HStack(spacing: 0) {
                        Button(action: { selectedTab = "Holdings" }) {
                            VStack(spacing: 8) {
                                Text("Holdings")
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(selectedTab == "Holdings" ? .appGreen : .white)
                                Rectangle()
                                    .fill(selectedTab == "Holdings" ? Color.appGreen : Color.clear)
                                    .frame(height: 2)
                            }
                        }
                        
                        Spacer()
                        
                        Button(action: { selectedTab = "Creations" }) {
                            VStack(spacing: 8) {
                                Text("Creations")
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(selectedTab == "Creations" ? .appGreen : .white)
                                Rectangle()
                                    .fill(selectedTab == "Creations" ? Color.appGreen : Color.clear)
                                    .frame(height: 2)
                            }
                        }
                    }
                    .padding(.horizontal)
                    
                    // Tab Content
                    if selectedTab == "Creations" {
                        VStack(spacing: 16) {
                            Text("Launch Your Own Meme Coins")
                                .font(.title3)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            
                            Text("Share it with your friends.")
                                .foregroundColor(.textGray)
                            
                            Button(action: {}) {
                                Text("Create Meme Coin")
                                    .font(.headline)
                                    .foregroundColor(.appBackground)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.appGreen)
                                    .cornerRadius(12)
                            }
                            .padding(.top)
                        }
                        .padding(.top, 40)
                        .padding(.horizontal)
                    } else {
                        Spacer()
                    }
                    
                    Spacer()
                }
            }
            .navigationBarHidden(true)
        }
    }
}

struct ActionButton: View {
    let icon: String
    let label: String
    
    var body: some View {
        VStack(spacing: 8) {
            Circle()
                .fill(Color.appGreen)
                .frame(width: 50, height: 50)
                .overlay(
                    Image(systemName: icon)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.appBackground)
                )
            
            Text(label)
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(.white)
        }
    }
}
