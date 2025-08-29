import SwiftUI

struct ChatView: View {
    @Bindable private var appState: AppState
    private var router: AppRouter { AppRouter(appState: appState) }
    
    @State private var messageText = ""
    @State private var messages: [ChatMessage] = [
        ChatMessage(text: "你好！我是你的虚拟人生助手，告诉我你想要什么场景，我来帮你生成。", isUser: false, timestamp: Date())
    ]
    
    init(appState: AppState) {
        self.appState = appState
    }
    
    var body: some View {
        VStack {
            // 聊天消息列表
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(messages) { message in
                        ChatBubble(message: message)
                    }
                }
                .padding()
            }
            
            // 输入框
            HStack {
                TextField("输入你的想法...", text: $messageText)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                
                Button(action: sendMessage) {
                    Image(systemName: "paperplane.fill")
                        .foregroundColor(.blue)
                }
                .disabled(messageText.isEmpty)
            }
            .padding()
        }
        .navigationTitle("AI助手")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func sendMessage() {
        guard !messageText.isEmpty else { return }
        
        let userMessage = ChatMessage(
            text: messageText,
            isUser: true,
            timestamp: Date()
        )
        messages.append(userMessage)
        
        let userInput = messageText
        messageText = ""
        
        // 模拟AI回复
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            let aiResponse = generateAIResponse(to: userInput)
            let aiMessage = ChatMessage(
                text: aiResponse,
                isUser: false,
                timestamp: Date()
            )
            messages.append(aiMessage)
        }
    }
    
    private func generateAIResponse(to userInput: String) -> String {
        let lowercased = userInput.lowercased()
        
        if lowercased.contains("旅游") || lowercased.contains("旅行") {
            return "好的！我来帮你生成一个旅游场景。你想要去哪个国家？比如巴黎铁塔、东京樱花、马尔代夫海滩等等。"
        } else if lowercased.contains("车") || lowercased.contains("跑车") {
            return "酷！我来帮你生成一个豪华跑车场景。你想要什么品牌的跑车？法拉利、兰博基尼、保时捷等等。"
        } else if lowercased.contains("房子") || lowercased.contains("别墅") {
            return "太棒了！我来帮你生成一个豪宅场景。你想要海景别墅、山间豪宅、还是城市顶层公寓？"
        } else if lowercased.contains("奢侈品") || lowercased.contains("名表") {
            return "奢华！我来帮你生成一个奢侈品场景。你想要名表、包包、珠宝还是其他奢侈品？"
        } else {
            return "听起来很有趣！我可以帮你生成各种场景。你可以描述得更具体一些，比如场景、风格、地点等等。"
        }
    }
}

struct ChatBubble: View {
    let message: ChatMessage
    
    var body: some View {
        HStack {
            if message.isUser {
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    Text(message.text)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(18)
                    
                    Text(message.timestamp, style: .time)
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            } else {
                VStack(alignment: .leading, spacing: 4) {
                    Text(message.text)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(Color(.systemGray5))
                        .foregroundColor(.primary)
                        .cornerRadius(18)
                    
                    Text(message.timestamp, style: .time)
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
            }
        }
    }
}
