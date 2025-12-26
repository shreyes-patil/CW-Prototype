import SwiftUI

struct TokenDetailView: View {
    let token: Token
    @Environment(\.presentationMode) var presentationMode
    
    // State for interactive chart
    @State private var selectedPrice: Double? = nil
    // Dummy history data (simulated based on token price trends)
    @State private var chartData: [Double] = []
    
    // Computed theme color based on price change
    var trendColor: Color {
        token.priceChangePercentage24h >= 0 ? .appGreen : .appRed
    }

    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Custom Navbar
                HStack {
                    Button(action: { presentationMode.wrappedValue.dismiss() }) {
                        Image(systemName: "arrow.left")
                            .font(.system(size: 20))
                            .foregroundColor(.white)
                    }
                    Spacer()
                    // Token Icon/Name
                    HStack {
                        Circle()
                            .fill(Color.gray.opacity(0.3))
                            .frame(width: 30, height: 30)
                            .overlay(Text(token.symbol.prefix(1)).font(.caption).bold().foregroundColor(.white))
                        
                        Text(token.name)
                            .font(.headline)
                            .foregroundColor(.white)
                    }
                    Spacer()
                    Image(systemName: "star")
                        .foregroundColor(.textGray)
                    SizedBox(width: 16)
                    Image(systemName: "square.and.arrow.up")
                        .foregroundColor(.textGray)
                }
                .padding()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        // Header Price
                        VStack(alignment: .leading, spacing: 5) {
                            Text(token.name)
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            
                            Text(selectedPrice != nil ? String(format: "$%.6f", selectedPrice!) : token.formattedPrice)
                                .font(.system(size: 40, weight: .bold))
                                .foregroundColor(.white)
                            
                            HStack {
                                Image(systemName: token.priceChangePercentage24h >= 0 ? "arrowtriangle.up.fill" : "arrowtriangle.down.fill")
                                    .font(.caption)
                                Text("\(token.priceChangePercentage24h, specifier: "%.2f")% (Simulated) Today")
                                    .font(.subheadline)
                            }
                            .foregroundColor(trendColor)
                            .opacity(selectedPrice != nil ? 0 : 1)
                        }
                        .padding(.horizontal)
                        
                        // Interactive Chart
                        InteractiveChartView(dataPoints: chartData, lineColor: trendColor, selectedPrice: $selectedPrice)
                            .frame(height: 250)
                            .padding(.vertical)
                            .onAppear {
                                generateDummyData()
                            }
                        
                        // Timeframe Tabs 
                        HStack(spacing: 0) {
                            ForEach(["LIVE", "1D", "1W", "1M", "3M", "1Y", "ALL"], id: \.self) { time in
                                Text(time)
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(time == "1D" ? .appBackground : trendColor)
                                    .padding(.vertical, 8)
                                    .frame(maxWidth: .infinity)
                                    .background(time == "1D" ? trendColor : Color.clear)
                                    .cornerRadius(8)
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.8)
                            }
                        }
                        .padding(.horizontal)
                        
                        // Action Buttons
                        HStack(spacing: 16) {
                            Button(action: {}) {
                                HStack {
                                    Image(systemName: "doc.on.doc")
                                    Text("DBRB...moon")
                                        .lineLimit(1)
                                }
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.cardBackground)
                                .cornerRadius(12)
                                .foregroundColor(.white)
                            }
                            
                            Button(action: {}) {
                                HStack {
                                    Image(systemName: "globe")
                                    Text("Website")
                                }
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.cardBackground)
                                .cornerRadius(12)
                                .foregroundColor(.white)
                            }
                        }
                        .padding(.horizontal)
                        
                        // Stats Grid
                        VStack(alignment: .leading, spacing: 20) {
                            Text("Stats")
                                .font(.title3)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .padding(.top, 16) 
                            
                            HStack(alignment: .top) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Holders").foregroundColor(.textGray)
                                    Text("1.2K").foregroundColor(.white).bold()
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("24h volume").foregroundColor(.textGray)
                                    Text("$\(Int(token.volume24h/1000))K").foregroundColor(.white).bold()
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            
                            HStack(alignment: .top) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Market cap").foregroundColor(.textGray)
                                    Text("$\(Int(token.marketCap/1000))K").foregroundColor(.white).bold()
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Circulating supply").foregroundColor(.textGray)
                                    Text("1.0B").foregroundColor(.white).bold()
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            
                             VStack(alignment: .leading, spacing: 4) {
                                Text("Created").foregroundColor(.textGray)
                                Text("11 hours ago").foregroundColor(.white).bold()
                            }
                            
                            Text("ChadWallet is not an exchange...")
                                .font(.caption2)
                                .foregroundColor(.textGray)
                                .padding(.top, 8)
                        }
                        .padding()
                    }
                }
                
                // Bottom Buy/Sell
                HStack(spacing: 16) {
                    Button(action: {}) {
                        Text("Buy")
                            .font(.headline)
                            .foregroundColor(.appBackground)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.appGreen)
                            .cornerRadius(12)
                    }
                    
                    Button(action: {}) {
                        Text("Sell")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.appRed)
                            .cornerRadius(12)
                    }
                }
                .padding()
                .background(Color.appBackground)
            }
        }
        .navigationBarHidden(true)
    }
    
    // Helper to generate dummy chart data
    func generateDummyData() {
        // Start roughly near the current price and add random walk
        var points: [Double] = []
        var current = token.price * 0.8 // Start lower
        
        for i in 0..<50 {
            points.append(current)
            // Trend upwards
            let randomChange = Double.random(in: -0.05...0.10) * current
            current += randomChange
            
            // Force end near actual price
            if i > 40 {
                let diff = (token.price - current) / Double(50 - i)
                current += diff
            }
        }
        points.append(token.price)
        chartData = points
    }
    
    // Helper SizedBox
    func SizedBox(width: CGFloat? = nil, height: CGFloat? = nil) -> some View {
        Spacer().frame(width: width, height: height)
    }
}
