import SwiftUI

struct GenerationDetailView: View {
    let sceneType: SceneType
    @Bindable private var appState: AppState
    private var router: AppRouter { AppRouter(appState: appState) }
    
    init(appState: AppState, sceneType: SceneType) {
        self.appState = appState
        self.sceneType = sceneType
    }
    
    var body: some View {
        VStack(spacing: 20) {
            // 场景类型信息
            VStack(spacing: 16) {
                Image(systemName: sceneType.iconName)
                    .font(.system(size: 60))
                    .foregroundColor(.blue)
                
                Text(sceneType.displayName)
                    .font(.title)
                    .fontWeight(.bold)
                
                Text("生成你的\(sceneType.displayName)场景")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding()
            
            // 生成选项
            VStack(spacing: 16) {
                Button("开始生成") {
                    // 开始生成场景
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                
                Button("查看历史") {
                    // 查看该类型的历史
                }
                .buttonStyle(.bordered)
            }
            .padding()
            
            Spacer()
        }
        .navigationTitle("生成详情")
        .navigationBarTitleDisplayMode(.inline)
    }
}
