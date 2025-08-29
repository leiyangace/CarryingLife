import SwiftUI

struct SettingsView: View {
    @State private var notificationsEnabled = true
    @State private var autoSaveEnabled = true
    @State private var selectedLanguage = "简体中文"
    @State private var selectedTheme = "跟随系统"
    
    private let languages = ["简体中文", "English", "日本語"]
    private let themes = ["跟随系统", "浅色模式", "深色模式"]
    
    var body: some View {
        List {
            Section("通知设置") {
                Toggle("推送通知", isOn: $notificationsEnabled)
                Toggle("生成完成提醒", isOn: $notificationsEnabled)
            }
            
            Section("应用设置") {
                Toggle("自动保存", isOn: $autoSaveEnabled)
                
                HStack {
                    Text("语言")
                    Spacer()
                    Picker("语言", selection: $selectedLanguage) {
                        ForEach(languages, id: \.self) { language in
                            Text(language).tag(language)
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                }
                
                HStack {
                    Text("主题")
                    Spacer()
                    Picker("主题", selection: $selectedTheme) {
                        ForEach(themes, id: \.self) { theme in
                            Text(theme).tag(theme)
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                }
            }
            
            Section("隐私设置") {
                Button("隐私政策") {
                    // 打开隐私政策
                }
                
                Button("用户协议") {
                    // 打开用户协议
                }
                
                Button("清除缓存") {
                    // 清除缓存
                }
            }
            
            Section("关于") {
                HStack {
                    Text("版本")
                    Spacer()
                    Text("1.0.0")
                        .foregroundColor(.secondary)
                }
                
                Button("检查更新") {
                    // 检查更新
                }
                
                Button("意见反馈") {
                    // 意见反馈
                }
            }
        }
        .navigationTitle("设置")
        .navigationBarTitleDisplayMode(.inline)
    }
}
