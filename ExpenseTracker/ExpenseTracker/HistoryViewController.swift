import UIKit

final class HistoryViewController: UITableViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "History"
        navigationController?.navigationBar.prefersLargeTitles = true
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "ExpenseCell")
        tableView.backgroundColor = .systemGroupedBackground
        tableView.rowHeight = 72
        tableView.tableFooterView = UIView()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        ExpenseStore.shared.expenses.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ExpenseCell", for: indexPath)
        let expense = ExpenseStore.shared.expenses[indexPath.row]
        var content = cell.defaultContentConfiguration()
        content.text = expense.title
        content.secondaryText = "\(expense.category) • \(DateFormatter.localizedString(from: expense.date, dateStyle: .medium, timeStyle: .none))"
        content.image = UIImage(systemName: icon(for: expense.category))
        content.imageProperties.tintColor = .systemIndigo
        content.textProperties.font = .systemFont(ofSize: 16, weight: .semibold)
        cell.contentConfiguration = content
        let amount = UILabel()
        amount.text = DashboardViewController.currency(expense.amount)
        amount.font = .systemFont(ofSize: 15, weight: .semibold)
        amount.sizeToFit()
        cell.accessoryView = amount
        cell.backgroundColor = .secondarySystemGroupedBackground
        return cell
    }

    override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool { true }

    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            ExpenseStore.shared.delete(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
        }
    }

    override func tableView(_ tableView: UITableView, titleForDeleteConfirmationButtonForRowAt indexPath: IndexPath) -> String? {
        "Delete"
    }

    private func icon(for category: String) -> String {
        switch category {
        case "Food": return "fork.knife"
        case "Travel": return "car.fill"
        case "Bills": return "doc.text.fill"
        default: return "tag.fill"
        }
    }
}
