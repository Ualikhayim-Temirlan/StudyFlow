import SwiftUI

struct LoginView: View {
    @EnvironmentObject private var sessionVM: SessionViewModel
    @State private var username = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Spacer()

                VStack(spacing: 8) {
                    Image(systemName: "book.closed.fill")
                        .font(.system(size: 56))
                        .foregroundStyle(.blue)
                        .symbolEffect(.bounce, value: username)
                    Text("StudyFlow")
                        .font(.largeTitle.bold())
                    Text("Твоя ежедневная учебная рутина")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                VStack(spacing: 16) {
                    TextField("Имя пользователя", text: $username)
                        .textFieldStyle(.roundedBorder)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()

                    Button {
                        sessionVM.login(username: username)
                    } label: {
                        Text("Войти")
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
                .padding()
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20))

                Spacer()
            }
            .padding()
            .navigationTitle("Авторизация")
        }
    }
}
