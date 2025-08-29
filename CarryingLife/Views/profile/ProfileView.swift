import SwiftUI

struct ProfileView: View {
    @Bindable private var appState: AppState
    private var router: AppRouter { AppRouter(appState: appState) }
    
    init(appState: AppState) {
        self.appState = appState
    }
    
    var body: some View {
        List {
            // 用户信息
            Section {
                HStack {
                    Image(systemName: "person.circle.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.blue)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("虚拟人生用户")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text("创造无限可能")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                }
                .padding(.vertical, 8)
            }
            
            // 功能选项
            Section("我的内容") {
                Button(action: { router.showHistory() }) {
                    HStack {
                        Image(systemName: "clock.fill")
                            .foregroundColor(.blue)
                        Text("生成历史")
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
            
            // 设置选项
            Section("设置") {
                Button(action: { router.showSettings() }) {
                    HStack {
                        Image(systemName: "gearshape.fill")
                            .foregroundColor(.blue)
                        Text("应用设置")
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                Button(action: { router.showAbout() }) {
                    HStack {
                        Image(systemName: "info.circle.fill")
                            .foregroundColor(.blue)
                        Text("关于应用")
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
        .navigationTitle("我的")
    }
}
