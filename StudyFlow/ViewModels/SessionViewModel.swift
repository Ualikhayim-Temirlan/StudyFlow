import Foundation

final class SessionViewModel: ObservableObject {
    @Published var user: User

    private let dataManager: DataManager

    init(dataManager: DataManager = .shared) {
        self.dataManager = dataManager
        self.user = dataManager.loadUser()
    }

    func login(username: String) {
        let cleaned = username.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleaned.isEmpty else { return }

        user = User(username: cleaned, isLoggedIn: true)
        dataManager.saveUser(user)
    }

    func logout() {
        user = User(username: "", isLoggedIn: false)
        dataManager.saveUser(user)
    }
}
