import Foundation
import SwiftUI
import Observation

@Observable
class AppState {
    // 为每个标签页维护独立的导航路径，这是一个字典
    var tabPaths: [TabType: NavigationPath] = [:]
    
    // 当前选中的标签页
    var selectedTab: TabType = .home
    
    // 历史页面选中的Tab
    var selectedHistoryTab: HistoryTabType = .car
    
    var selectedScene: VirtualScene?
    
    init() {
        // 初始化每个标签页的路径
        for tab in TabType.allCases {
            tabPaths[tab] = NavigationPath()
        }
    }
    
    // 获取当前标签页的路径
    var currentPath: NavigationPath {
        get { tabPaths[selectedTab] ?? NavigationPath() }
        set { tabPaths[selectedTab] = newValue }
    }
    
    // 获取特定标签页的路径绑定
    func pathBinding(for tab: TabType) -> Binding<NavigationPath> {
        Binding(
            get: { self.tabPaths[tab] ?? NavigationPath() },
            set: { self.tabPaths[tab] = $0 }
        )
    }
    
    // 示例数据
    var sampleScenes: [VirtualScene] = [
        VirtualScene(type: .travel, title: "巴黎铁塔之旅", description: "在浪漫的巴黎铁塔下留下美好回忆", imageURL: "paris_eiffel", isGenerated: false, createdAt: Date()),
        VirtualScene(type: .car, title: "豪华跑车", description: "驾驶梦想中的跑车驰骋街头", imageURL: "luxury_car", isGenerated: false, createdAt: Date()),
        VirtualScene(type: .house, title: "海景别墅", description: "拥有无敌海景的豪华别墅", imageURL: "seaside_villa", isGenerated: false, createdAt: Date()),
        VirtualScene(type: .luxury, title: "名表收藏", description: "展示你的奢华品味", imageURL: "luxury_watch", isGenerated: false, createdAt: Date())
    ]
}

// 扩展，实现CaseIterable接口，这段代码定义了一个扩展，让TabType遵循CaseIterable协议。CaseIterable协议允许我们通过.allCases访问所有枚举情况的集合。
extension TabType: CaseIterable {
    static var allCases: [TabType] {
        return [.home, .chat, .profile]
    }
}
