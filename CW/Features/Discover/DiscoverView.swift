import SwiftUI

struct DiscoverView: View {
    @State private var searchText = ""
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Header
                    HStack {
                        Text("Discover")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        Spacer()
                        Image(systemName: "magnifyingglass.circle.fill")
                            .font(.system(size: 30))
                            .foregroundColor(.textGray)
                    }
                    .padding()
                    
                    ScrollView {
                        VStack(spacing: 24) {
                            
                            // Spotlight Section
                            SpotlightCard()
                                .padding(.horizontal)
                            
                            // Trending Narratives
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Trending Narratives")
                                    .font(.title3)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                                    .padding(.horizontal)
                                
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 16) {
                                        NarrativeCard(emoji: "🤖", title: "AI Agents", color: .purple)
                                        NarrativeCard(emoji: "😸", title: "Cat Coins", color: .orange)
                                        NarrativeCard(emoji: "🇺🇸", title: "PolitiFi", color: .blue)
                                        NarrativeCard(emoji: "🎮", title: "GameFi", color: .appGreen)
                                    }
                                    .padding(.horizontal)
                                }
                            }
                            
                            // Live Mints Feed
                            VStack(alignment: .leading, spacing: 12) {
                                HStack {
                                    Text("Live Mints")
                                        .font(.title3)
                                        .fontWeight(.bold)
                                        .foregroundColor(.white)
                                    
                                    Circle()
                                        .fill(Color.appGreen)
                                        .frame(width: 8, height: 8)
                                        .padding(.bottom, 2)
                                    
                                    Spacer()
                                }
                                .padding(.horizontal)
                                
                                LazyVStack(spacing: 12) {
                                    MintRow(name: "Pepe 2.0", symbol: "PEPE2", time: "Just now")
                                    MintRow(name: "ElonMars", symbol: "ELON", time: "1m ago")
                                    MintRow(name: "DogeKiller", symbol: "KILL", time: "3m ago")
                                    MintRow(name: "SafeMoon Original", symbol: "SAFE", time: "5m ago")
                                    MintRow(name: "Based Brett", symbol: "BRETT", time: "8m ago")
                                }
                                .padding(.horizontal)
                            }
                            
                            Spacer(minLength: 50)
                        }
                        .padding(.vertical)
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Components

struct SpotlightCard: View {
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(gradient: Gradient(colors: [.purple, .blue]), startPoint: .topLeading, endPoint: .bottomTrailing)
                .frame(height: 180)
                .cornerRadius(16)
            
            VStack(alignment: .leading, spacing: 6) {
                Text("SPOTLIGHT")
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.white.opacity(0.8))
                
                Text("The Rise of AI Memes")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Text("How autonomous agents are taking over.")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.9))
            }
            .padding()
        }
    }
}

struct NarrativeCard: View {
    let emoji: String
    let title: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(emoji)
                .font(.largeTitle)
            
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
                .lineLimit(2)
        }
        .padding()
        .frame(width: 120, height: 120)
        .background(color.opacity(0.2))
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(color.opacity(0.5), lineWidth: 1)
        )
    }
}

struct MintRow: View {
    let name: String
    let symbol: String
    let time: String
    
    var body: some View {
        HStack {
            Circle()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 40, height: 40)
                .overlay(Text(String(name.prefix(1))).fontWeight(.bold).foregroundColor(.white))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(name)
                    .font(.headline)
                    .foregroundColor(.white)
                Text(symbol)
                    .font(.caption)
                    .foregroundColor(.textGray)
            }
            
            Spacer()
            
            Text(time)
                .font(.caption)
                .foregroundColor(.appGreen)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.appGreen.opacity(0.1))
                .cornerRadius(4)
        }
        .padding()
        .background(Color.cardBackground)
        .cornerRadius(12)
    }
}
