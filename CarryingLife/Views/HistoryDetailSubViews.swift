import SwiftUI

// 买车历史详情页面
struct CarHistoryDetailView: View {
    let historyId: String
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // 历史详情内容
                VStack(spacing: 16) {
                    Image(systemName: "car.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.blue)
                    
                    Text("买车历史详情")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("历史ID: \(historyId)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding()
                
                // 详细信息
                VStack(alignment: .leading, spacing: 12) {
                    DetailRow(title: "车型", value: "豪华跑车")
                    DetailRow(title: "品牌", value: "法拉利")
                    DetailRow(title: "颜色", value: "红色")
                    DetailRow(title: "生成时间", value: "2024-01-15")
                    DetailRow(title: "状态", value: "已完成")
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)
                
                // 操作按钮
                VStack(spacing: 12) {
                    Button("重新生成") {
                        // 重新生成逻辑
                    }
                    .buttonStyle(.borderedProminent)
                    .frame(maxWidth: .infinity)
                    
                    Button("分享到朋友圈") {
                        // 分享逻辑
                    }
                    .buttonStyle(.bordered)
                    .frame(maxWidth: .infinity)
                }
                .padding()
                
                Spacer()
            }
        }
        .navigationTitle("买车历史详情")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// 买房历史详情页面
struct HouseHistoryDetailView: View {
    let historyId: String
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // 历史详情内容
                VStack(spacing: 16) {
                    Image(systemName: "house.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.green)
                    
                    Text("买房历史详情")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("历史ID: \(historyId)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding()
                
                // 详细信息
                VStack(alignment: .leading, spacing: 12) {
                    DetailRow(title: "房型", value: "海景别墅")
                    DetailRow(title: "位置", value: "马尔代夫")
                    DetailRow(title: "面积", value: "500平方米")
                    DetailRow(title: "生成时间", value: "2024-01-15")
                    DetailRow(title: "状态", value: "已完成")
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)
                
                // 操作按钮
                VStack(spacing: 12) {
                    Button("重新生成") {
                        // 重新生成逻辑
                    }
                    .buttonStyle(.borderedProminent)
                    .frame(maxWidth: .infinity)
                    
                    Button("分享到朋友圈") {
                        // 分享逻辑
                    }
                    .buttonStyle(.bordered)
                    .frame(maxWidth: .infinity)
                }
                .padding()
                
                Spacer()
            }
        }
        .navigationTitle("买房历史详情")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// 旅游历史详情页面
struct TravelHistoryDetailView: View {
    let historyId: String
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // 历史详情内容
                VStack(spacing: 16) {
                    Image(systemName: "airplane")
                        .font(.system(size: 60))
                        .foregroundColor(.orange)
                    
                    Text("旅游历史详情")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("历史ID: \(historyId)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding()
                
                // 详细信息
                VStack(alignment: .leading, spacing: 12) {
                    DetailRow(title: "目的地", value: "巴黎")
                    DetailRow(title: "景点", value: "埃菲尔铁塔")
                    DetailRow(title: "季节", value: "春季")
                    DetailRow(title: "生成时间", value: "2024-01-15")
                    DetailRow(title: "状态", value: "已完成")
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)
                
                // 操作按钮
                VStack(spacing: 12) {
                    Button("重新生成") {
                        // 重新生成逻辑
                    }
                    .buttonStyle(.borderedProminent)
                    .frame(maxWidth: .infinity)
                    
                    Button("分享到朋友圈") {
                        // 分享逻辑
                    }
                    .buttonStyle(.bordered)
                    .frame(maxWidth: .infinity)
                }
                .padding()
                
                Spacer()
            }
        }
        .navigationTitle("旅游历史详情")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// 详情行组件
struct DetailRow: View {
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Text(title)
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            Spacer()
            
            Text(value)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.primary)
        }
    }
}
