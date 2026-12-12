import UIKit

final class DashboardViewController: UIViewController {
    private let scrollView = UIScrollView()
    private let content = UIStackView()
    private let totalLabel = UILabel()
    private let countLabel = UILabel()
    private let recentStack = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Expense Tracker"
        view.backgroundColor = .systemGroupedBackground
        navigationController?.navigationBar.prefersLargeTitles = true
        buildUI()
        let swipe = UISwipeGestureRecognizer(target: self, action: #selector(openHistory))
        swipe.direction = .left
        view.addGestureRecognizer(swipe)
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        refresh()
    }

    private func buildUI() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        content.axis = .vertical
        content.spacing = 18
        content.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(content)
        NSLayoutConstraint.activate([
            content.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 20),
            content.leadingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.leadingAnchor, constant: 20),
            content.trailingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.trailingAnchor, constant: -20),
            content.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -24)
        ])

        let summary = UIView()
        summary.backgroundColor = .systemIndigo
        summary.layer.cornerRadius = 20
        summary.heightAnchor.constraint(equalToConstant: 170).isActive = true

        let heading = UILabel()
        heading.text = "Total expenses"
        heading.textColor = .white.withAlphaComponent(0.85)
        heading.font = .systemFont(ofSize: 16, weight: .medium)
        totalLabel.text = "$0.00"
        totalLabel.textColor = .white
        totalLabel.font = .systemFont(ofSize: 34, weight: .bold)
        countLabel.text = "0 transactions"
        countLabel.textColor = .white.withAlphaComponent(0.85)
        countLabel.font = .systemFont(ofSize: 14)
        let summaryStack = UIStackView(arrangedSubviews: [heading, totalLabel, countLabel])
        summaryStack.axis = .vertical
        summaryStack.spacing = 10
        summaryStack.translatesAutoresizingMaskIntoConstraints = false
        summary.addSubview(summaryStack)
        NSLayoutConstraint.activate([
            summaryStack.leadingAnchor.constraint(equalTo: summary.leadingAnchor, constant: 22),
            summaryStack.trailingAnchor.constraint(equalTo: summary.trailingAnchor, constant: -22),
            summaryStack.centerYAnchor.constraint(equalTo: summary.centerYAnchor)
        ])
        content.addArrangedSubview(summary)

        let quick = UIButton(type: .system)
        quick.setTitle("＋  Add an expense", for: .normal)
        quick.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        quick.backgroundColor = .secondarySystemGroupedBackground
        quick.tintColor = .systemIndigo
        quick.layer.cornerRadius = 14
        quick.heightAnchor.constraint(equalToConstant: 54).isActive = true
        quick.addTarget(self, action: #selector(openAdd), for: .touchUpInside)
        content.addArrangedSubview(quick)

        let recentTitle = UILabel()
        recentTitle.text = "Recent activity"
        recentTitle.font = .systemFont(ofSize: 21, weight: .bold)
        content.addArrangedSubview(recentTitle)

        recentStack.axis = .vertical
        recentStack.spacing = 10
        content.addArrangedSubview(recentStack)

        let hint = UILabel()
        hint.text = "Tip: swipe left anywhere on this screen to view your full history."
        hint.font = .systemFont(ofSize: 13)
        hint.textColor = .secondaryLabel
        hint.numberOfLines = 0
        content.addArrangedSubview(hint)
    }

    private func refresh() {
        let store = ExpenseStore.shared
        totalLabel.text = Self.currency(store.total)
        countLabel.text = "\(store.expenses.count) transaction\(store.expenses.count == 1 ? "" : "s")"
        recentStack.arrangedSubviews.forEach { $0.removeFromSuperview() }
        if store.expenses.isEmpty {
            let empty = UILabel()
            empty.text = "No expenses yet. Add your first expense to get started."
            empty.textColor = .secondaryLabel
            empty.numberOfLines = 0
            recentStack.addArrangedSubview(empty)
        } else {
            for expense in store.expenses.prefix(5) {
                let row = UIStackView()
                row.axis = .horizontal
                row.alignment = .center
                let left = UIStackView()
                left.axis = .vertical
                left.spacing = 3
                let name = UILabel()
                name.text = expense.title
                name.font = .systemFont(ofSize: 16, weight: .semibold)
                let detail = UILabel()
                detail.text = "\(expense.category) • \(DateFormatter.localizedString(from: expense.date, dateStyle: .medium, timeStyle: .none))"
                detail.font = .systemFont(ofSize: 12)
                detail.textColor = .secondaryLabel
                left.addArrangedSubview(name)
                left.addArrangedSubview(detail)
                let amount = UILabel()
                amount.text = Self.currency(expense.amount)
                amount.font = .systemFont(ofSize: 16, weight: .semibold)
                row.addArrangedSubview(left)
                row.addArrangedSubview(UIView())
                row.addArrangedSubview(amount)
                row.backgroundColor = .secondarySystemGroupedBackground
                row.layoutMargins = UIEdgeInsets(top: 13, left: 14, bottom: 13, right: 14)
                row.isLayoutMarginsRelativeArrangement = true
                row.layer.cornerRadius = 12
                recentStack.addArrangedSubview(row)
            }
        }
    }

    @objc private func openAdd() { tabBarController?.selectedIndex = 1 }
    @objc private func openHistory() { tabBarController?.selectedIndex = 2 }

    static func currency(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = Locale.current.currencyCode ?? "USD"
        return formatter.string(from: NSNumber(value: value)) ?? String(format: "%.2f", value)
    }
}
