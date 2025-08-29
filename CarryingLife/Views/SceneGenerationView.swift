import SwiftUI

struct SceneGenerationView: View {
    let sceneType: SceneType
    @State private var promptText = ""
    @State private var isGenerating = false
    @State private var generatedImage: UIImage?
    @State private var selectedStyle = "真实风格"
    @State private var selectedLocation = "任意地点"
    
    private let styles = ["真实风格", "艺术风格", "卡通风格", "复古风格", "未来风格"]
    private let locations = ["任意地点", "巴黎", "东京", "纽约", "伦敦", "迪拜", "马尔代夫", "瑞士", "意大利"]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // 场景类型标题
                VStack(spacing: 8) {
                    Image(systemName: sceneType.iconName)
                        .font(.system(size: 60))
                        .foregroundColor(.blue)
                    
                    Text(sceneType.displayName)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("自定义你的\(sceneType.displayName)场景")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.top)
                
                // 风格选择
                VStack(alignment: .leading, spacing: 12) {
                    Text("选择风格")
                        .font(.headline)
                        .fontWeight(.semibold)
                    
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 12) {
                        ForEach(styles, id: \.self) { style in
                            Button(action: {
                                selectedStyle = style
                            }) {
                                Text(style)
                                    .font(.subheadline)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(selectedStyle == style ? Color.blue : Color(.systemGray6))
                                    .foregroundColor(selectedStyle == style ? .white : .primary)
                                    .cornerRadius(20)
                            }
                        }
                    }
                }
                .padding(.horizontal)
                
                // 地点选择
                VStack(alignment: .leading, spacing: 12) {
                    Text("选择地点")
                        .font(.headline)
                        .fontWeight(.semibold)
                    
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 12) {
                        ForEach(locations, id: \.self) { location in
                            Button(action: {
                                selectedLocation = location
                            }) {
                                Text(location)
                                    .font(.subheadline)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(selectedLocation == location ? Color.blue : Color(.systemGray6))
                                    .foregroundColor(selectedLocation == location ? .white : .primary)
                                    .cornerRadius(20)
                            }
                        }
                    }
                }
                .padding(.horizontal)
                
                // 自定义提示词
                VStack(alignment: .leading, spacing: 12) {
                    Text("自定义描述")
                        .font(.headline)
                        .fontWeight(.semibold)
                    
                    TextField("描述你想要的场景细节...", text: $promptText, axis: .vertical)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .lineLimit(3...6)
                }
                .padding(.horizontal)
                
                // 生成按钮
                Button(action: generateScene) {
                    HStack {
                        if isGenerating {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                .scaleEffect(0.8)
                        } else {
                            Image(systemName: "wand.and.stars")
                        }
                        
                        Text(isGenerating ? "生成中..." : "开始生成")
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .disabled(isGenerating)
                .padding(.horizontal)
                
                // 生成结果
                if let generatedImage = generatedImage {
                    VStack(spacing: 16) {
                        Text("生成完成！")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Image(uiImage: generatedImage)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(maxHeight: 300)
                            .cornerRadius(16)
                            .shadow(color: .black.opacity(0.2), radius: 8, x: 0, y: 4)
                        
                        Button(action: saveAndShare) {
                            HStack {
                                Image(systemName: "square.and.arrow.up")
                                Text("保存并分享")
                                    .fontWeight(.semibold)
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.green)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                        }
                    }
                    .padding(.horizontal)
                }
                
                Spacer(minLength: 100)
            }
        }
        .navigationTitle("生成场景")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func generateScene() {
        isGenerating = true
        
        // 构建完整的提示词
        let fullPrompt = buildFullPrompt()
        print("生成提示词: \(fullPrompt)")
        
        // 模拟生成过程
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            isGenerating = false
            
            // 这里应该调用真实的AI图像生成API
            // 现在只是模拟生成成功
            generatedImage = UIImage(systemName: sceneType.iconName)
        }
    }
    
    private func buildFullPrompt() -> String {
        var prompt = "一个\(sceneType.displayName)的场景"
        
        if selectedLocation != "任意地点" {
            prompt += "，地点在\(selectedLocation)"
        }
        
        if selectedStyle != "真实风格" {
            prompt += "，采用\(selectedStyle)"
        }
        
        if !promptText.isEmpty {
            prompt += "，\(promptText)"
        }
        
        return prompt
    }
    
    private func saveAndShare() {
        // 这里应该实现保存和分享功能
        print("保存并分享生成的场景")
    }
}
