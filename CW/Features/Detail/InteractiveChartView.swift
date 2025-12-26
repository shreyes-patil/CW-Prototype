import SwiftUI

struct InteractiveChartView: View {
    let dataPoints: [Double]
    let lineColor: Color
    
    @Binding var selectedPrice: Double?
    
    @State private var dragLocation: CGPoint? = nil
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Main Chart Line
                LineShape(dataPoints: dataPoints)
                    .stroke(lineColor, lineWidth: 2)
                
                // Fill Gradient (Optional, for better visuals)
                LineShape(dataPoints: dataPoints, closePath: true)
                    .fill(LinearGradient(gradient: Gradient(colors: [lineColor.opacity(0.2), Color.clear]), startPoint: .top, endPoint: .bottom))
                
                // Drag Indicator
                if let dragLocation = dragLocation, let index = getIndex(at: dragLocation, width: geometry.size.width) {
                    let point = point(at: index, in: geometry.size)
                    
                    // Vertical Line
                    Path { path in
                        path.move(to: CGPoint(x: point.x, y: 0))
                        path.addLine(to: CGPoint(x: point.x, y: geometry.size.height))
                    }
                    .stroke(Color.white.opacity(0.5), style: StrokeStyle(lineWidth: 1, dash: [4]))
                    
                    // Dot at intersection
                    Circle()
                        .fill(Color.white)
                        .frame(width: 8, height: 8)
                        .position(point)
                    
                    // Update Binding
                    Color.clear
                        .onAppear {
                            selectedPrice = dataPoints[index]
                        }
                        .onChange(of: index) { newIndex in
                            selectedPrice = dataPoints[newIndex]
                        }
                }
            }
            .contentShape(Rectangle()) // Make entire area touchable
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        dragLocation = value.location
                    }
                    .onEnded { _ in
                        dragLocation = nil
                        selectedPrice = nil // Reset when released
                    }
            )
        }
    }
    
    private func getIndex(at location: CGPoint, width: CGFloat) -> Int? {
        guard !dataPoints.isEmpty else { return nil }
        let step = width / CGFloat(dataPoints.count - 1)
        let index = Int(round(location.x / step))
        return min(max(0, index), dataPoints.count - 1)
    }
    
    private func point(at index: Int, in size: CGSize) -> CGPoint {
        guard !dataPoints.isEmpty else { return .zero }
        let minVal = dataPoints.min() ?? 0
        let maxVal = dataPoints.max() ?? 1
        let range = maxVal - minVal
        
        // Avoid division by zero
        let safeRange = range == 0 ? 1 : range
        
        let stepX = size.width / CGFloat(dataPoints.count - 1)
        let x = CGFloat(index) * stepX
        
        // Y is inverted (0 is top)
        // Normalized value between 0 and 1
        let normalizedY = (dataPoints[index] - minVal) / safeRange
        let y = size.height * (1 - CGFloat(normalizedY))
        
        return CGPoint(x: x, y: y)
    }
}

struct LineShape: Shape {
    var dataPoints: [Double]
    var closePath: Bool = false
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        guard dataPoints.count > 1 else { return path }
        
        let minVal = dataPoints.min() ?? 0
        let maxVal = dataPoints.max() ?? 1
        let range = maxVal - minVal
        let safeRange = range == 0 ? 1 : range
        
        let stepX = rect.width / CGFloat(dataPoints.count - 1)
        
        let points = dataPoints.enumerated().map { (index, value) -> CGPoint in
            let normalizedY = (value - minVal) / safeRange
            let y = rect.height * (1 - CGFloat(normalizedY))
            return CGPoint(x: CGFloat(index) * stepX, y: y)
        }
        
        path.move(to: points[0])
        for i in 1..<points.count {
            path.addLine(to: points[i])
        }
        
        if closePath {
            path.addLine(to: CGPoint(x: rect.width, y: rect.height))
            path.addLine(to: CGPoint(x: 0, y: rect.height))
            path.closeSubpath()
        }
        
        return path
    }
}
