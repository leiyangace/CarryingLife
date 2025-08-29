import Foundation
import SwiftUI
// 导航管理器
final class AppRouter {
    let appState: AppState
    
    init(appState: AppState) {
        self.appState = appState
    }
    
    // 导航到新页面（在当前标签页）
    func navigate(to route: Route) {
        appState.currentPath.append(route)
    }
    
    // 主页面导航
    func showSceneDetail(_ scene: VirtualScene) {
        appState.selectedScene = scene
        let route = Route.sceneDetail(scene)
        navigate(to: route)
    }
    
    func showSceneGeneration(_ sceneType: SceneType) {
        let route = Route.sceneGeneration(sceneType)
        navigate(to: route)
    }
    
    func showSettings() {
        let route = Route.settings
        navigate(to: route)
    }
    
    func showHistory() {
        let route = Route.history
        navigate(to: route)
    }
    
    func showAbout() {
        let route = Route.about
        navigate(to: route)
    }
    
    // 子页面导航（有独立TabView）
    func showHistoryDetail(_ historyTab: HistoryTabType) {
        let route = Route.historyDetail(historyTab)
        navigate(to: route)
    }
    
    func showGenerationDetail(_ sceneType: SceneType) {
        let route = Route.generationDetail(sceneType)
        navigate(to: route)
    }
    
    // 子页面的子页面导航
    func showCarHistoryDetail(_ historyId: String) {
        let route = Route.carHistoryDetail(historyId)
        navigate(to: route)
    }
    
    func showHouseHistoryDetail(_ historyId: String) {
        let route = Route.houseHistoryDetail(historyId)
        navigate(to: route)
    }
    
    func showTravelHistoryDetail(_ historyId: String) {
        let route = Route.travelHistoryDetail(historyId)
        navigate(to: route)
    }
    
    // 返回导航
    func navigateBack() {
        if !appState.currentPath.isEmpty {
            appState.currentPath.removeLast()
        }
    }
    
    func popToRoot() {
        appState.currentPath = NavigationPath()
    }
    
    func pop() {
        navigateBack()
    }
    
    // 返回到指定层级
    func popToLevel(_ level: Int) {
        while appState.currentPath.count > level {
            appState.currentPath.removeLast()
        }
    }
    
    // 切换到特定标签页
    func switchTo(tab: TabType) {
        appState.selectedTab = tab
    }
}
