import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    
    // Top Tab selections
    let categories = ["New", "Trending", "Finalists", "Graduated", "Favorites"]
    @State private var selectedCategory = "New"
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Header Area
                    HStack {
                        NavigationLink(destination: SettingsView()) {
                            Image(systemName: "gearshape") 
                                .font(.system(size: 20))
                                .foregroundColor(.textGray)
                                .padding(10)
                                .background(Color.cardBackground)
                                .clipShape(Circle())
                        }
                        
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.textGray)
                            TextField("Search tokens...", text: $viewModel.searchText)
                                .foregroundColor(.white)
                        }
                        .padding(10)
                        .background(Color.cardBackground)
                        .cornerRadius(20)
                    }
                    .padding(.horizontal)
                    .padding(.top, 10)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 20) {
                            ForEach(categories, id: \.self) { category in
                                Button(action: { selectedCategory = category }) {
                                    VStack(spacing: 4) {
                                        Text(category)
                                            .font(.system(size: 16, weight: selectedCategory == category ? .bold : .regular))
                                            .foregroundColor(selectedCategory == category ? .appGreen : .white)
                                        
                                        if selectedCategory == category {
                                            Rectangle()
                                                .fill(Color.appGreen)
                                                .frame(height: 2)
                                        } else {
                                            Rectangle()
                                                .fill(Color.clear)
                                                .frame(height: 2)
                                        }
                                    }
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    .padding(.vertical, 16)
                    
                    // Token List
                    ScrollView {
                        LazyVStack(spacing: 0) {
                            ForEach(viewModel.filteredTokens) { token in
                                NavigationLink(destination: TokenDetailView(token: token)) {
                                    TokenRowView(token: token)
                                        .padding(.horizontal)
                                        .padding(.vertical, 8)
                                }
                            }
                        }
                        .padding(.bottom, 20) // Avoid overlap with Tab Bar
                    }
                }
            }
            .navigationBarHidden(true)
        }
        // Force dark scheme for preview consistency
        .preferredColorScheme(.dark)
    }
}
