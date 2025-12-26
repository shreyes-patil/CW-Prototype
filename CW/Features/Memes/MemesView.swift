import SwiftUI

struct MemesView: View {
    let memes = ["pepe_meme", "doge_meme", "shiba_meme", "cat_meme"] // Dummy names
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Header
                    HStack {
                        Text("Memes")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        Spacer()
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 30))
                            .foregroundColor(.appGreen)
                    }
                    .padding()
                    
                    ScrollView {
                        LazyVStack(spacing: 24) {
                            ForEach(0..<10) { index in
                                MemeCard(index: index)
                            }
                        }
                        .padding(.bottom, 20)
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

struct MemeCard: View {
    let index: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header
            HStack {
                Circle()
                    .fill(Color.gray)
                    .frame(width: 32, height: 32)
                Text("MemeLord_\(index)")
                    .font(.headline)
                    .foregroundColor(.white)
                Spacer()
                Text("2h ago")
                    .font(.caption)
                    .foregroundColor(.textGray)
            }
            .padding(.horizontal)
            
            // Image Placeholder
            Rectangle()
                .fill(Color.cardBackground)
                .frame(height: 300)
                .overlay(
                    Image(systemName: "photo")
                        .font(.largeTitle)
                        .foregroundColor(.textGray)
                )
            
            // Actions
            HStack(spacing: 20) {
                ActionIcon(icon: "heart", count: "\(Int.random(in: 100...999))")
                ActionIcon(icon: "message", count: "\(Int.random(in: 10...99))")
                ActionIcon(icon: "arrow.2.squarepath", count: "\(Int.random(in: 5...50))") // Retweet/Share
                Spacer()
                Image(systemName: "square.and.arrow.up")
                    .foregroundColor(.textGray)
            }
            .padding(.horizontal)
        }
        .padding(.vertical)
        .background(Color.appBackground) // Or card background if preferred
    }
}

struct ActionIcon: View {
    let icon: String
    let count: String
    
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
            Text(count)
        }
        .font(.subheadline)
        .foregroundColor(.textGray)
    }
}
