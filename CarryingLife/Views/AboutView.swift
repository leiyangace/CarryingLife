import SwiftUI

struct AboutView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // 应用图标
                Image(systemName: "app.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)
                
                // 应用信息
                VStack(spacing: 8) {
                    Text("虚拟人生")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("版本 1.0.0")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                // 应用描述
                VStack(alignment: .leading, spacing: 12) {
                    Text("应用介绍")
                        .font(.headline)
                        .fontWeight(.semibold)
                    
                    Text("虚拟人生是一款帮助用户生成各种虚拟场景的应用，让用户可以在社交媒体上分享精彩的生活瞬间。")
                        .font(.body)
                        .foregroundColor(.secondary)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                
                // 功能特点
                VStack(alignment: .leading, spacing: 12) {
                    Text("主要功能")
                        .font(.headline)
                        .fontWeight(.semibold)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        FeatureRow(icon: "airplane", title: "旅游场景", description: "生成各种旅游场景")
                        FeatureRow(icon: "car.fill", title: "汽车场景", description: "展示豪华汽车")
                        FeatureRow(icon: "house.fill", title: "房产场景", description: "虚拟豪宅体验")
                        FeatureRow(icon: "diamond.fill", title: "奢侈品", description: "展示奢华生活")
                    }
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                
                Spacer()
            }
            .padding()
        }
        .navigationTitle("关于应用")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct FeatureRow: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(.blue)
                .frame(width: 24)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                Text(description)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
    }
}
