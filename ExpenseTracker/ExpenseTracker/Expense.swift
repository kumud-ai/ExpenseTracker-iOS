import Foundation

struct Expense: Codable {
    let id: UUID
    let title: String
    let amount: Double
    let category: String
    let date: Date

    init(title: String, amount: Double, category: String, date: Date = Date()) {
        self.id = UUID()
        self.title = title
        self.amount = amount
        self.category = category
        self.date = date
    }
}

final class ExpenseStore {
    static let shared = ExpenseStore()
    private let storageKey = "saved_expenses_v1"
    private(set) var expenses: [Expense] = []

    private init() { load() }

    func add(_ expense: Expense) {
        expenses.insert(expense, at: 0)
        save()
    }

    func delete(at index: Int) {
        guard expenses.indices.contains(index) else { return }
        expenses.remove(at: index)
        save()
    }

    var total: Double { expenses.reduce(0) { $0 + $1.amount } }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? JSONDecoder().decode([Expense].self, from: data) else {
            expenses = []
            return
        }
        expenses = decoded.sorted { $0.date > $1.date }
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(expenses) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }
}
