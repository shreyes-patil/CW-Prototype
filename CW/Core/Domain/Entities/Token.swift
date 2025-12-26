import Foundation

struct Token: Identifiable, Codable {
    let id: String
    let name: String
    let symbol: String
    let price: Double
    let priceChangePercentage24h: Double
    let volume24h: Double
    let marketCap: Double
    let imageUrl: String
    let isFavorite: Bool
    
    // Helper for dummy data
    var formattedPrice: String {
        return String(format: "$%.6f", price)
    }
    
    var formattedChange: String {
        let sign = priceChangePercentage24h >= 0 ? "+" : ""
        return "\(sign)\(String(format: "%.2f", priceChangePercentage24h))%"
    }
}
