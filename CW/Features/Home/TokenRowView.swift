import SwiftUI

struct TokenRowView: View {
    let token: Token
    
    var body: some View {
        HStack {
            ZStack {
                Circle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 44, height: 44)
                
                // For now, simple text or SF Symbol. Replacing with actual image loading later if real URLs existed.
                // Using system images for dummy data to match screenshots roughly
                if token.imageUrl == "duck" {
                    Image(systemName: "bird.fill")
                        .foregroundColor(.yellow)
                } else if token.imageUrl == "larpball" {
                    Image(systemName: "circle.fill")
                        .foregroundColor(.gray)
                } else {
                    Text(token.symbol.prefix(1))
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(token.name)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                
                Text("$\(String(format: "%.2f", token.marketCap / 1000))K") // Rough approx for dummy display
                    .font(.system(size: 14))
                    .foregroundColor(.textGray)
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 4) {
                Text(token.formattedPrice)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                
                HStack(spacing: 2) {
                    Image(systemName: token.priceChangePercentage24h >= 0 ? "arrowtriangle.up.fill" : "arrowtriangle.down.fill")
                        .font(.caption2)
                    Text(token.formattedChange)
                        .font(.system(size: 12, weight: .medium))
                }
                .foregroundColor(token.priceChangePercentage24h >= 0 ? .appGreen : .appRed)
            }
        }
        .padding(.vertical, 8)
        .background(Color.appBackground) 
    }
}
