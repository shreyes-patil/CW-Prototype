import Foundation

class TokenLocalDataSource {
    static let shared = TokenLocalDataSource()
    
    // Dummy Data matching screenshots
    let tokens: [Token] = [
        Token(id: "1", name: "DUCKOFF", symbol: "DUCKOFF", price: 0.000868, priceChangePercentage24h: 16849.79, volume24h: 62600, marketCap: 868380, imageUrl: "duck", isFavorite: false),
        Token(id: "2", name: "larpball", symbol: "larpball", price: 0.000553, priceChangePercentage24h: 13318.39, volume24h: 50000, marketCap: 552790, imageUrl: "larpball", isFavorite: false),
        Token(id: "3", name: "HeliumRobotics", symbol: "He", price: 0.000175, priceChangePercentage24h: 8354.61, volume24h: 10000, marketCap: 174950, imageUrl: "helium", isFavorite: false),
        Token(id: "4", name: "Buy The Pikachu", symbol: "BTP", price: 0.000237, priceChangePercentage24h: 5845.75, volume24h: 20000, marketCap: 237200, imageUrl: "pikachu", isFavorite: false),
        Token(id: "5", name: "this is eligable to t...", symbol: "ELIGIBLE", price: 0.001163, priceChangePercentage24h: 3918.13, volume24h: 110000, marketCap: 1160000, imageUrl: "eligible", isFavorite: false),
        Token(id: "6", name: "BALLDROP", symbol: "BALL", price: 0.000183, priceChangePercentage24h: 3715.60, volume24h: 12000, marketCap: 182610, imageUrl: "balldrop", isFavorite: false),
        Token(id: "7", name: "HOT Coin", symbol: "HO", price: 0.000278, priceChangePercentage24h: 3423.85, volume24h: 25000, marketCap: 278420, imageUrl: "hot", isFavorite: false),
        Token(id: "8", name: "army gang", symbol: "ARMY", price: 0.000449, priceChangePercentage24h: 3358.90, volume24h: 40000, marketCap: 433990, imageUrl: "army", isFavorite: false),
        Token(id: "9", name: "FIH GODL WIFMAS", symbol: "WIFMAS", price: 0.041, priceChangePercentage24h: 3181.14, volume24h: 3000000, marketCap: 405980000, imageUrl: "wifmas", isFavorite: false),
        Token(id: "10", name: "The Low State Player", symbol: "LSP", price: 0.000006, priceChangePercentage24h: 37.36, volume24h: 1000, marketCap: 6460, imageUrl: "lowstate", isFavorite: false),
        Token(id: "11", name: "Facebook", symbol: "FB", price: 0.000003, priceChangePercentage24h: -33.34, volume24h: 500, marketCap: 3450, imageUrl: "facebook", isFavorite: false),
        Token(id: "12", name: "HAPPY NEW YEAR", symbol: "HNY", price: 0.000009, priceChangePercentage24h: 36.85, volume24h: 2000, marketCap: 8770, imageUrl: "hny", isFavorite: false),
        Token(id: "13", name: "Wrapped SOL", symbol: "SOL", price: 121.28, priceChangePercentage24h: -2.1, volume24h: 45000000, marketCap: 80000000000, imageUrl: "sol", isFavorite: true)
    ]
    
    func getTokens() -> [Token] {
        return tokens
    }
}
