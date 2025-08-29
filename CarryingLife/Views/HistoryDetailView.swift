import SwiftUI

struct HistoryDetailView: View {
    @Bindable private var appState: AppState
    private var router: AppRouter { AppRouter(appState: appState) }
    
    init(appState: AppState) {
        self.appState = appState
    }
    
    var body: some View {
        // 子TabView - 历史页面的底部导航栏
        TabView(selection: $appState.selectedHistoryTab) {
            // 买车历史Tab
            CarHistoryView(appState: appState)
                .tabItem {
                    Label("买车历史", systemImage: "car.fill")
                }
                .tag(HistoryTabType.car)
            
            // 买房历史Tab
            HouseHistoryView(appState: appState)
                .tabItem {
                    Label("买房历史", systemImage: "house.fill")
                }
                .tag(HistoryTabType.house)
            
            // 旅游历史Tab
            TravelHistoryView(appState: appState)
                .tabItem {
                    Label("旅游历史", systemImage: "airplane")
                }
                .tag(HistoryTabType.travel)
        }
        .navigationTitle("历史详情")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// 买车历史页面
struct CarHistoryView: View {
    @Bindable private var appState: AppState
    private var router: AppRouter { AppRouter(appState: appState) }
    
    @State private var carHistories: [VirtualScene] = []
    
    init(appState: AppState) {
        self.appState = appState
    }
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(carHistories) { scene in
                    Button(action: {
                        router.showCarHistoryDetail(scene.id.uuidString)
                    }) {
                        CarHistoryRow(scene: scene)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding()
        }
        .navigationTitle("买车历史")
        .onAppear {
            loadCarHistories()
        }
    }
    
    private func loadCarHistories() {
        // 加载买车历史数据
        carHistories = appState.sampleScenes.filter { $0.type == .car }
    }
}

// 买房历史页面
struct HouseHistoryView: View {
    @Bindable private var appState: AppState
    private var router: AppRouter { AppRouter(appState: appState) }
    
    @State private var houseHistories: [VirtualScene] = []
    
    init(appState: AppState) {
        self.appState = appState
    }
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(houseHistories) { scene in
                    Button(action: {
                        router.showHouseHistoryDetail(scene.id.uuidString)
                    }) {
                        HouseHistoryRow(scene: scene)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding()
        }
        .navigationTitle("买房历史")
        .onAppear {
            loadHouseHistories()
        }
    }
    
    private func loadHouseHistories() {
        // 加载买房历史数据
        houseHistories = appState.sampleScenes.filter { $0.type == .house }
    }
}

// 旅游历史页面
struct TravelHistoryView: View {
    @Bindable private var appState: AppState
    private var router: AppRouter { AppRouter(appState: appState) }
    
    @State private var travelHistories: [VirtualScene] = []
    
    init(appState: AppState) {
        self.appState = appState
    }
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(travelHistories) { scene in
                    Button(action: {
                        router.showTravelHistoryDetail(scene.id.uuidString)
                    }) {
                        TravelHistoryRow(scene: scene)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding()
        }
        .navigationTitle("旅游历史")
        .onAppear {
            loadTravelHistories()
        }
    }
    
    private func loadTravelHistories() {
        // 加载旅游历史数据
        travelHistories = appState.sampleScenes.filter { $0.type == .travel }
    }
}

// 历史行组件
struct CarHistoryRow: View {
    let scene: VirtualScene
    
    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color(.systemGray5))
                .frame(width: 60, height: 60)
                .overlay(
                    Image(systemName: "car.fill")
                        .font(.system(size: 24))
                        .foregroundColor(.blue)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(scene.title)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Text(scene.description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
                
                Text(scene.createdAt, style: .date)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct HouseHistoryRow: View {
    let scene: VirtualScene
    
    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color(.systemGray5))
                .frame(width: 60, height: 60)
                .overlay(
                    Image(systemName: "house.fill")
                        .font(.system(size: 24))
                        .foregroundColor(.green)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(scene.title)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Text(scene.description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
                
                Text(scene.createdAt, style: .date)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct TravelHistoryRow: View {
    let scene: VirtualScene
    
    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color(.systemGray5))
                .frame(width: 60, height: 60)
                .overlay(
                    Image(systemName: "airplane")
                        .font(.system(size: 24))
                        .foregroundColor(.orange)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(scene.title)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Text(scene.description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
                
                Text(scene.createdAt, style: .date)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}
