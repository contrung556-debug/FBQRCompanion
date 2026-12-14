import SwiftUI
import AVFoundation

@main
struct FBQRCompanionApp: App {
    var body: some Scene { WindowGroup { ContentView() } }
}

struct FriendCandidate: Identifiable {
    let id = UUID()
    var name: String
    var mutualFriends: Int
}

struct ContentView: View {
    @AppStorage("oledMode") private var oledMode = true
    @State private var text = ""
    @State private var friends: [FriendCandidate] = []
    @State private var newName = ""
    @State private var newCount = ""
    private let speaker = AVSpeechSynthesizer()

    var body: some View {
        TabView {
            NavigationStack {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Không gian nội dung").font(.title2.bold())
                    TextEditor(text: $text).frame(minHeight: 220)
                        .padding(8).background(.thinMaterial, in: RoundedRectangle(cornerRadius: 14))
                    HStack {
                        Button { speak(text) } label: { Label("Đọc văn bản", systemImage: "speaker.wave.2") }
                            .buttonStyle(.borderedProminent).disabled(text.isEmpty)
                        Button { UIPasteboard.general.string = text } label: { Label("Sao chép", systemImage: "doc.on.doc") }
                            .buttonStyle(.bordered)
                    }
                    Spacer()
                }.padding().navigationTitle("FBQR Companion")
            }.tabItem { Label("Trang chủ", systemImage: "house") }

            NavigationStack {
                List {
                    Section("Thêm thủ công") {
                        TextField("Tên người", text: $newName)
                        TextField("Số bạn chung", text: $newCount).keyboardType(.numberPad)
                        Button("Thêm vào danh sách") {
                            let name = newName.trimmingCharacters(in: .whitespacesAndNewlines)
                            guard !name.isEmpty else { return }
                            friends.append(.init(name: name, mutualFriends: max(0, Int(newCount) ?? 0)))
                            friends.sort { $0.mutualFriends > $1.mutualFriends }
                            newName = ""; newCount = ""
                        }
                    }
                    Section("Danh sách gợi ý") {
                        if friends.isEmpty { Text("Chưa có dữ liệu. Hãy tự thêm tên và số bạn chung.").foregroundStyle(.secondary) }
                        ForEach(friends) { item in
                            VStack(alignment: .leading) {
                                Text(item.name).font(.headline)
                                Text("\(item.mutualFriends) bạn chung").font(.caption).foregroundStyle(.secondary)
                            }
                        }.onDelete { friends.remove(atOffsets: $0) }
                    }
                }.navigationTitle("Bạn bè").toolbar { EditButton() }
            }.tabItem { Label("Bạn bè", systemImage: "person.2") }

            NavigationStack {
                Form {
                    Section("Giao diện") { Toggle("Giao diện OLED tối", isOn: $oledMode) }
                    Section("Quyền riêng tư") {
                        Text("Ứng dụng chỉ xử lý nội dung bạn tự nhập hoặc chọn. Không tự truy cập tài khoản Facebook, tin nhắn hay nội dung riêng tư.")
                    }
                    Section("Thông tin") {
                        LabeledContent("Phiên bản", value: "0.4.0")
                        LabeledContent("Nền tảng", value: "iOS 17 trở lên")
                    }
                }.navigationTitle("Cài đặt")
            }.tabItem { Label("Cài đặt", systemImage: "gear") }
        }.preferredColorScheme(oledMode ? .dark : .light)
    }

    private func speak(_ value: String) {
        guard !value.isEmpty else { return }
        speaker.stopSpeaking(at: .immediate)
        let utterance = AVSpeechUtterance(string: value)
        utterance.voice = AVSpeechSynthesisVoice(language: "vi-VN")
        speaker.speak(utterance)
    }
}
