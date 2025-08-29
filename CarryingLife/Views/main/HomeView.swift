import SwiftUI

struct HomeView: View {
    @Bindable private var appState: AppState
    private var router: AppRouter { AppRouter(appState: appState) }
    
    init(appState: AppState) {
        self.appState = appState
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // 欢迎标题
                VStack(spacing: 8) {
                    Text("虚拟人生")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                    
                    Text("创造你想要的任何场景")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.top)
                
                // 场景类型网格
                LazyVGrid(columns: [
                    GridItem(.flexible()),
                    GridItem(.flexible())
                ], spacing: 16) {
                    ForEach(SceneType.allCases, id: \.self) { sceneType in
                        Button(action: {
                            router.showSceneGeneration(sceneType)
                        }) {
                            SceneTypeCard(sceneType: sceneType)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                
                // 热门场景
                VStack(alignment: .leading, spacing: 16) {
                    Text("热门场景")
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    LazyVStack(spacing: 12) {
                        ForEach(appState.sampleScenes) { scene in
                            Button(action: {
                                router.showSceneDetail(scene)
                            }) {
                                SceneCard(scene: scene)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                }
            }
            .padding()
        }
        .navigationTitle("首页")
    }
}

struct SceneTypeCard: View {
    let sceneType: SceneType
    
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: sceneType.iconName)
                .font(.system(size: 40))
                .foregroundColor(.blue)
            
            Text(sceneType.displayName)
                .font(.headline)
                .foregroundColor(.primary)
                .multilineTextAlignment(.center)
        }
        .frame(height: 120)
        .frame(maxWidth: .infinity)
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }
}

struct SceneCard: View {
    let scene: VirtualScene
    
    var body: some View {
        HStack(spacing: 12) {
            // 场景图片
            RoundedRectangle(cornerRadius: 8)
                .fill(Color(.systemGray5))
                .frame(width: 80, height: 80)
                .overlay(
                    Image(systemName: scene.type.iconName)
                        .font(.system(size: 32))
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
                
                HStack {
                    Image(systemName: scene.type.iconName)
                        .font(.caption)
                        .foregroundColor(.blue)
                    
                    Text(scene.type.displayName)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    if scene.isGenerated {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.green)
                    }
                }
            }
            
            Spacer()
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}
