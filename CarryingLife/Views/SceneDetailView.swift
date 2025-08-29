import SwiftUI

struct SceneDetailView: View {
    let scene: VirtualScene
    @State private var isGenerating = false
    @State private var generatedImage: UIImage?
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // 场景图片
                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(.systemGray5))
                        .frame(height: 300)
                    
                    if let generatedImage = generatedImage {
                        Image(uiImage: generatedImage)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(height: 300)
                            .clipped()
                            .cornerRadius(16)
                    } else {
                        VStack(spacing: 16) {
                            Image(systemName: scene.type.iconName)
                                .font(.system(size: 60))
                                .foregroundColor(.blue)
                            
                            Text("点击生成图片")
                                .font(.headline)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                .onTapGesture {
                    generateImage()
                }
                
                // 场景信息
                VStack(alignment: .leading, spacing: 16) {
                    Text(scene.title)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text(scene.description)
                        .font(.body)
                        .foregroundColor(.secondary)
                    
                    HStack {
                        Label(scene.type.displayName, systemImage: scene.type.iconName)
                            .font(.subheadline)
                            .foregroundColor(.blue)
                        
                        Spacer()
                        
                        Text(scene.createdAt, style: .date)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.horizontal)
                
                // 操作按钮
                VStack(spacing: 12) {
                    Button(action: generateImage) {
                        HStack {
                            if isGenerating {
                                ProgressView()
                                    .scaleEffect(0.8)
                            } else {
                                Image(systemName: "wand.and.stars")
                            }
                            Text(isGenerating ? "生成中..." : "生成图片")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                    .disabled(isGenerating)
                    
                    Button(action: shareImage) {
                        HStack {
                            Image(systemName: "square.and.arrow.up")
                            Text("分享到朋友圈")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                    .disabled(generatedImage == nil)
                }
                .padding(.horizontal)
            }
        }
        .navigationTitle("场景详情")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func generateImage() {
        isGenerating = true
        
        // 模拟AI图片生成过程
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            // 这里应该调用真实的AI图片生成API
            // 现在只是模拟生成完成
            isGenerating = false
            
            // 创建一个示例图片（实际应用中应该是AI生成的图片）
            let size = CGSize(width: 300, height: 300)
            UIGraphicsBeginImageContextWithOptions(size, false, 0)
            
            let context = UIGraphicsGetCurrentContext()!
            context.setFillColor(UIColor.systemBlue.cgColor)
            context.fill(CGRect(origin: .zero, size: size))
            
            let text = scene.title
            let attributes: [NSAttributedString.Key: Any] = [
                .font: UIFont.systemFont(ofSize: 24, weight: .bold),
                .foregroundColor: UIColor.white
            ]
            
            let textSize = text.size(withAttributes: attributes)
            let textRect = CGRect(
                x: (size.width - textSize.width) / 2,
                y: (size.height - textSize.height) / 2,
                width: textSize.width,
                height: textSize.height
            )
            
            text.draw(in: textRect, withAttributes: attributes)
            
            generatedImage = UIGraphicsGetImageFromCurrentImageContext()
            UIGraphicsEndImageContext()
        }
    }
    
    private func shareImage() {
        guard let image = generatedImage else { return }
        
        let activityVC = UIActivityViewController(
            activityItems: [image],
            applicationActivities: nil
        )
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {
            window.rootViewController?.present(activityVC, animated: true)
        }
    }
}
