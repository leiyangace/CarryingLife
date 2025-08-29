import SwiftUI

/// 生成历史记录
struct HistoryView: View {
    @Bindable private var appState: AppState
    private var router: AppRouter { AppRouter(appState: appState) }
    
    init(appState: AppState) {
        self.appState = appState
    }
    
    var body: some View {
        List {
            Section("历史分类") {
                ForEach(HistoryTabType.allCases, id: \.self) { historyTab in
                    Button(action: {
                        router.showHistoryDetail(historyTab)
                    }) {
                        HStack {
                            Image(systemName: historyTab.iconName)
                                .foregroundColor(.blue)
                            Text(historyTab.displayName)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            
            Section("最近生成") {
                ForEach(appState.sampleScenes) { scene in
                    SceneHistoryRow(scene: scene)
                }
            }
        }
        .navigationTitle("生成历史")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct SceneHistoryRow: View {
    let scene: VirtualScene
    
    var body: some View {
        HStack(spacing: 12) {
            // 场景缩略图
            RoundedRectangle(cornerRadius: 8)
                .fill(Color(.systemGray5))
                .frame(width: 60, height: 60)
                .overlay(
                    Image(systemName: scene.type.iconName)
                        .font(.system(size: 24))
                        .foregroundColor(.blue)
                )
            
            // 场景信息
            VStack(alignment: .leading, spacing: 4) {
                Text(scene.title)
                    .font(.headline)
                    .lineLimit(1)
                
                Text(scene.description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
                
                HStack {
                    Label(scene.type.displayName, systemImage: scene.type.iconName)
                        .font(.caption)
                        .foregroundColor(.blue)
                    
                    Spacer()
                    
                    Text(scene.createdAt, style: .date)
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            // 状态指示器
            if scene.isGenerated {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
            } else {
                Image(systemName: "clock")
                    .foregroundColor(.orange)
            }
        }
        .padding(.vertical, 4)
    }
}
