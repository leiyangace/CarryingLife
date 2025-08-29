import Foundation

enum Route: Hashable {
    // 底部导航栏页面
    case home
    case chat
    case profile
    
    // 独立页面（无底部导航栏）
    case sceneDetail(VirtualScene)
    case sceneGeneration(SceneType)
    case settings
    case history
    case about
    
    // 子页面路由（有独立的TabView）
    case historyDetail(HistoryTabType)  // 历史详情页面，包含子TabView
    case generationDetail(SceneType)    // 生成详情页面，包含子TabView
    
    // 子页面的子页面
    case carHistoryDetail(String)       // 买车历史详情
    case houseHistoryDetail(String)     // 买房历史详情
    case travelHistoryDetail(String)    // 旅游历史详情
}

enum TabType {
    case home
    case chat
    case profile
}

enum HistoryTabType: String, CaseIterable {
    case car = "car"
    case house = "house"
    case travel = "travel"
    
    var displayName: String {
        switch self {
        case .car: return "买车历史"
        case .house: return "买房历史"
        case .travel: return "旅游历史"
        }
    }
    
    var iconName: String {
        switch self {
        case .car: return "car.fill"
        case .house: return "house.fill"
        case .travel: return "airplane"
        }
    }
}

enum SceneType: String, CaseIterable {
    case travel = "travel"
    case car = "car"
    case house = "house"
    case luxury = "luxury"
    case business = "business"
    case lifestyle = "lifestyle"
    
    var displayName: String {
        switch self {
        case .travel: return "国外旅游"
        case .car: return "买车"
        case .house: return "买房"
        case .luxury: return "奢侈品"
        case .business: return "商务场景"
        case .lifestyle: return "生活方式"
        }
    }
    
    var iconName: String {
        switch self {
        case .travel: return "airplane"
        case .car: return "car.fill"
        case .house: return "house.fill"
        case .luxury: return "crown.fill"
        case .business: return "briefcase.fill"
        case .lifestyle: return "heart.fill"
        }
    }
}

struct VirtualScene: Identifiable, Hashable {
    let id = UUID()
    let type: SceneType
    let title: String
    let description: String
    let imageURL: String
    var isGenerated: Bool
    let createdAt: Date
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    static func == (lhs: VirtualScene, rhs: VirtualScene) -> Bool {
        lhs.id == rhs.id
    }
}

struct ChatMessage: Identifiable {
    let id = UUID()
    let text: String
    let isUser: Bool
    let timestamp: Date
}
