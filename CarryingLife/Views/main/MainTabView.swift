import SwiftUI

struct MainTabView: View {
    @Bindable private var appState: AppState
    
    init(appState: AppState) {
        self.appState = appState
    }
    
    var body: some View {
        // 使用单个NavigationStack包装整个应用
        NavigationStack(path: $appState.currentPath) {
            VStack(spacing: 0) {
                // 根据当前选中的标签页显示对应的根视图
                Group {
                    switch appState.selectedTab {
                    case .home:
                        HomeView(appState: appState)
                    case .chat:
                        ChatView(appState: appState)
                    case .profile:
                        ProfileView(appState: appState)
                    }
                }
                .navigationDestination(for: Route.self) { route in
                    destinationView(for: route)
                }
                
                // 自定义标签栏 - 占用底部位置
                CustomTabBar(selectedTab: $appState.selectedTab)
            }
        }
    }
    
    @ViewBuilder
    private func destinationView(for route: Route) -> some View {
        switch route {
        case .sceneDetail(let scene):
            SceneDetailView(scene: scene)
        case .sceneGeneration(let sceneType):
            SceneGenerationView(sceneType: sceneType)
        case .settings:
            SettingsView()
        case .history:
            HistoryView(appState: appState)
        case .about:
            AboutView()
        case .historyDetail(_):
            // 导航到历史详情页面（包含子TabView）
            HistoryDetailView(appState: appState)
        case .generationDetail(let sceneType):
            // 导航到生成详情页面（包含子TabView）
            GenerationDetailView(appState: appState, sceneType: sceneType)
        case .carHistoryDetail(let historyId):
            CarHistoryDetailView(historyId: historyId)
        case .houseHistoryDetail(let historyId):
            HouseHistoryDetailView(historyId: historyId)
        case .travelHistoryDetail(let historyId):
            TravelHistoryDetailView(historyId: historyId)
        default:
            EmptyView()
        }
    }
}

// 自定义标签栏 - 设计成和系统TabView一模一样
struct CustomTabBar: View {
    @Binding var selectedTab: TabType
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(TabType.allCases, id: \.self) { tab in
                Button(action: {
                    selectedTab = tab
                }) {
                    VStack(spacing: 4) {
                        Image(systemName: iconName(for: tab))
                            .font(.system(size: 24, weight: .medium))
                            .foregroundColor(selectedTab == tab ? .accentColor : .secondary)
                        
                        Text(displayName(for: tab))
                            .font(.system(size: 10, weight: .medium))
                            .foregroundColor(selectedTab == tab ? .accentColor : .secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
    }
    
    private func iconName(for tab: TabType) -> String {
        switch tab {
        case .home:
            return selectedTab == tab ? "house.fill" : "house"
        case .chat:
            return selectedTab == tab ? "message.fill" : "message"
        case .profile:
            return selectedTab == tab ? "person.fill" : "person"
        }
    }
    
    private func displayName(for tab: TabType) -> String {
        switch tab {
        case .home:
            return "首页"
        case .chat:
            return "聊天"
        case .profile:
            return "我的"
        }
    }
}


