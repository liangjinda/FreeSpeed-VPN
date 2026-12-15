
import SwiftUI

struct ContentView: View {
    @State private var isConnected = false
    @State private var selectedServer = "日本 🇯🇵"

    private let servers = [
        "日本 🇯🇵",
        "新加坡 🇸🇬",
        "美国 🇺🇸",
        "德国 🇩🇪"
    ]

    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.055, blue: 0.10)
                .ignoresSafeArea()

            VStack(spacing: 28) {
                HStack {
                    Image(systemName: "shield.fill")
                        .font(.largeTitle)
                        .foregroundColor(.green)

                    Text("FreeSpeed")
                        .font(.title.bold())
                        .foregroundColor(.white)

                    Spacer()

                    Text("FREE")
                        .font(.caption.bold())
                        .foregroundColor(.green)
                        .padding(8)
                        .background(.green.opacity(0.15))
                        .clipShape(Capsule())
                }

                Spacer()

                Text("网络连接状态")
                    .foregroundColor(.gray)

                Text(isConnected ? "已连接" : "尚未连接")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.white)

                Button {
                    // 演示界面：真实 VPN 隧道尚未接入
                } label: {
                    ZStack {
                        Circle()
                            .fill(Color.green.opacity(0.15))
                            .frame(width: 180, height: 180)

                        Circle()
                            .stroke(Color.green, lineWidth: 3)
                            .frame(width: 145, height: 145)

                        Image(systemName: "power")
                            .font(.system(size: 55))
                            .foregroundColor(.green)
                    }
                }

                Text("选择服务器")
                    .foregroundColor(.white)
                    .font(.headline)

                ForEach(servers, id: \.self) { server in
                    Button {
                        selectedServer = server
                    } label: {
                        HStack {
                            Text(server)
                            Spacer()
                            if selectedServer == server {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.green)
                            }
                        }
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.white.opacity(0.08))
                        .cornerRadius(14)
                    }
                }

                Spacer()

                Text("FreeSpeed VPN")
                    .foregroundColor(.gray)
            }
            .padding(24)
        }
    }
}
